package com.google.android.gms.ads.internal;

import android.app.Activity;
import android.content.Context;
import android.view.MotionEvent;
import android.view.View;
import androidx.exifinterface.media.ExifInterface;
import com.google.android.gms.ads.internal.client.zzay;
import com.google.android.gms.ads.internal.client.zzba;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.android.gms.internal.ads.zzavx;
import com.google.android.gms.internal.ads.zzavy;
import com.google.android.gms.internal.ads.zzazn;
import com.google.android.gms.internal.ads.zzazr;
import com.google.android.gms.internal.ads.zzazu;
import com.google.android.gms.internal.ads.zzazy;
import com.google.android.gms.internal.ads.zzbhv;
import com.google.android.gms.internal.ads.zzcew;
import com.google.android.gms.internal.ads.zzfwh;
import com.google.android.gms.internal.ads.zzfxe;
import com.google.android.gms.internal.ads.zzfxy;
import com.google.android.gms.internal.ads.zzhav;
import java.util.List;
import java.util.Vector;
import java.util.concurrent.Callable;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.Executor;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzk implements Runnable, zzazu {
    private static final long zzc = System.currentTimeMillis();
    protected boolean zza;
    private final boolean zzg;
    private final boolean zzh;
    private final Executor zzi;
    private final zzfwh zzj;
    private Context zzk;
    private final Context zzl;
    private VersionInfoParcel zzm;
    private final VersionInfoParcel zzn;
    private final boolean zzo;
    private int zzp;
    private final List zzd = new Vector();
    private final AtomicReference zze = new AtomicReference();
    private final AtomicReference zzf = new AtomicReference();
    final CountDownLatch zzb = new CountDownLatch(1);

    public zzk(Context context, VersionInfoParcel versionInfoParcel) {
        this.zzk = context;
        this.zzl = context;
        this.zzm = versionInfoParcel;
        this.zzn = versionInfoParcel;
        ExecutorService executorServiceNewCachedThreadPool = Executors.newCachedThreadPool();
        this.zzi = executorServiceNewCachedThreadPool;
        boolean zBooleanValue = ((Boolean) zzba.zzc().zzd(zzbhv.zzdn)).booleanValue();
        this.zzo = zBooleanValue;
        this.zzj = zzfwh.zza(context, executorServiceNewCachedThreadPool, zBooleanValue);
        this.zzg = ((Boolean) zzba.zzc().zzd(zzbhv.zzdk)).booleanValue();
        this.zzh = ((Boolean) zzba.zzc().zzd(zzbhv.zzdo)).booleanValue();
        if (((Boolean) zzba.zzc().zzd(zzbhv.zzdm)).booleanValue()) {
            this.zzp = 2;
        } else {
            this.zzp = 1;
        }
        if (!((Boolean) zzba.zzc().zzd(zzbhv.zzep)).booleanValue()) {
            this.zza = zzm();
        }
        if (((Boolean) zzba.zzc().zzd(zzbhv.zzem)).booleanValue()) {
            zzcew.zza.execute(this);
            return;
        }
        zzay.zza();
        if (com.google.android.gms.ads.internal.util.client.zzf.zzB()) {
            zzcew.zza.execute(this);
        } else {
            run();
        }
    }

    private final void zzq() {
        List<Object[]> list = this.zzd;
        zzazu zzazuVarZzs = zzs();
        if (list.isEmpty() || zzazuVarZzs == null) {
            return;
        }
        for (Object[] objArr : list) {
            try {
                int length = objArr.length;
                if (length == 1) {
                    zzazuVarZzs.zzd((MotionEvent) objArr[0]);
                } else if (length == 3) {
                    zzazuVarZzs.zze(((Integer) objArr[0]).intValue(), ((Integer) objArr[1]).intValue(), ((Integer) objArr[2]).intValue());
                }
            } catch (NullPointerException unused) {
            }
        }
        this.zzd.clear();
    }

    private final void zzr(boolean z) {
        String str = this.zzm.afmaVersion;
        Context contextZzt = zzt(this.zzk);
        zzavx zzavxVarZze = zzavy.zze();
        zzavxVarZze.zzb(z);
        zzavxVarZze.zza(str);
        this.zze.set(zzazy.zzt(contextZzt, (zzavy) zzavxVarZze.zzbu()));
    }

    private final zzazu zzs() {
        return zzp() == 2 ? (zzazu) this.zzf.get() : (zzazu) this.zze.get();
    }

    private static final Context zzt(Context context) {
        Context applicationContext = context.getApplicationContext();
        return applicationContext == null ? context : applicationContext;
    }

    private static final zzazr zzu(Context context, VersionInfoParcel versionInfoParcel, boolean z, boolean z2) {
        zzavx zzavxVarZze = zzavy.zze();
        zzavxVarZze.zzb(z);
        zzavxVarZze.zza(versionInfoParcel.afmaVersion);
        return zzazr.zza(zzt(context), (zzavy) zzavxVarZze.zzbu(), z2);
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            if (((Boolean) zzba.zzc().zzd(zzbhv.zzep)).booleanValue()) {
                this.zza = zzm();
            }
            boolean z = this.zzm.isClientJar;
            final boolean z2 = false;
            if (!((Boolean) zzba.zzc().zzd(zzbhv.zzbI)).booleanValue() && z) {
                z2 = true;
            }
            if (zzp() == 1) {
                zzr(z2);
                if (this.zzp == 2) {
                    this.zzi.execute(new Runnable() { // from class: com.google.android.gms.ads.internal.zzi
                        @Override // java.lang.Runnable
                        public final /* synthetic */ void run() {
                            this.zza.zzn(z2);
                        }
                    });
                }
            } else {
                long jCurrentTimeMillis = System.currentTimeMillis();
                try {
                    zzazr zzazrVarZzu = zzu(this.zzk, this.zzm, z2, this.zzo);
                    this.zzf.set(zzazrVarZzu);
                    if (this.zzh && !zzazrVarZzu.zzb()) {
                        this.zzp = 1;
                        zzr(z2);
                    }
                } catch (NullPointerException e) {
                    this.zzp = 1;
                    zzr(z2);
                    this.zzj.zzc(2031, System.currentTimeMillis() - jCurrentTimeMillis, e);
                }
            }
            this.zzb.countDown();
            this.zzk = null;
            this.zzm = null;
        } catch (Throwable th) {
            this.zzb.countDown();
            this.zzk = null;
            this.zzm = null;
            throw th;
        }
    }

    public final boolean zza() {
        try {
            this.zzb.await();
            return true;
        } catch (InterruptedException e) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzj("Interrupted during GADSignals creation.", e);
            return false;
        }
    }

    public final String zzb(Context context, byte[] bArr) {
        zzazu zzazuVarZzs;
        if (!zza() || (zzazuVarZzs = zzs()) == null) {
            return "";
        }
        zzq();
        try {
            return zzazuVarZzs.zzl(zzt(context));
        } catch (NullPointerException unused) {
            return "";
        }
    }

    public final String zzc() {
        int i = this.zzp;
        int i2 = i - 1;
        if (i != 0) {
            return i2 != 0 ? ExifInterface.GPS_MEASUREMENT_2D : "1";
        }
        throw null;
    }

    @Override // com.google.android.gms.internal.ads.zzazu
    public final void zzd(MotionEvent motionEvent) {
        zzazu zzazuVarZzs = zzs();
        if (zzazuVarZzs == null) {
            this.zzd.add(new Object[]{motionEvent});
            return;
        }
        zzq();
        try {
            zzazuVarZzs.zzd(motionEvent);
        } catch (NullPointerException unused) {
        }
    }

    @Override // com.google.android.gms.internal.ads.zzazu
    public final void zze(int i, int i2, int i3) {
        zzazu zzazuVarZzs = zzs();
        if (zzazuVarZzs == null) {
            this.zzd.add(new Object[]{Integer.valueOf(i), Integer.valueOf(i2), Integer.valueOf(i3)});
            return;
        }
        zzq();
        try {
            zzazuVarZzs.zze(i, i2, i3);
        } catch (NullPointerException unused) {
        }
    }

    @Override // com.google.android.gms.internal.ads.zzazu
    public final String zzf(Context context, String str, View view, Activity activity) {
        if (!zza()) {
            return "";
        }
        zzazu zzazuVarZzs = zzs();
        if (((Boolean) zzba.zzc().zzd(zzbhv.zzma)).booleanValue()) {
            zzt.zzc();
            com.google.android.gms.ads.internal.util.zzs.zzM(view, 4, null);
        }
        if (zzazuVarZzs == null) {
            return "";
        }
        zzq();
        try {
            return zzazuVarZzs.zzf(zzt(context), str, view, activity);
        } catch (NullPointerException unused) {
            return "";
        }
    }

    @Override // com.google.android.gms.internal.ads.zzazu
    public final String zzg(Context context, String str, View view) {
        return zzf(context, str, view, null);
    }

    @Override // com.google.android.gms.internal.ads.zzazu
    public final void zzh(View view) {
        zzazu zzazuVarZzs = zzs();
        if (zzazuVarZzs != null) {
            try {
                zzazuVarZzs.zzh(view);
            } catch (NullPointerException unused) {
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzazu
    public final void zzi(StackTraceElement[] stackTraceElementArr) {
        zzazu zzazuVarZzs;
        zzazu zzazuVarZzs2;
        if (((Boolean) zzba.zzc().zzd(zzbhv.zzdH)).booleanValue()) {
            if (this.zzb.getCount() != 0 || (zzazuVarZzs2 = zzs()) == null) {
                return;
            }
            try {
                zzazuVarZzs2.zzi(stackTraceElementArr);
                return;
            } catch (NullPointerException unused) {
                return;
            }
        }
        if (!zza() || (zzazuVarZzs = zzs()) == null) {
            return;
        }
        try {
            zzazuVarZzs.zzi(stackTraceElementArr);
        } catch (NullPointerException unused2) {
        }
    }

    @Override // com.google.android.gms.internal.ads.zzazu
    public final String zzj(Context context, View view, Activity activity) {
        try {
            if (!((Boolean) zzba.zzc().zzd(zzbhv.zzlZ)).booleanValue()) {
                zzazu zzazuVarZzs = zzs();
                if (((Boolean) zzba.zzc().zzd(zzbhv.zzma)).booleanValue()) {
                    zzt.zzc();
                    com.google.android.gms.ads.internal.util.zzs.zzM(view, 2, null);
                }
                return zzazuVarZzs != null ? zzazuVarZzs.zzj(context, view, activity) : "";
            }
            if (!zza()) {
                return "";
            }
            zzazu zzazuVarZzs2 = zzs();
            if (((Boolean) zzba.zzc().zzd(zzbhv.zzma)).booleanValue()) {
                zzt.zzc();
                com.google.android.gms.ads.internal.util.zzs.zzM(view, 2, null);
            }
            return zzazuVarZzs2 != null ? zzazuVarZzs2.zzj(context, view, activity) : "";
        } catch (NullPointerException unused) {
            return "";
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.google.android.gms.internal.ads.zzazu
    public final String zzk(final Context context) {
        try {
            return (String) zzhav.zzd(new Callable() { // from class: com.google.android.gms.ads.internal.zzj
                @Override // java.util.concurrent.Callable
                public final /* synthetic */ Object call() {
                    return this.zza.zzb(context, null);
                }
            }, this.zzi).get(((Integer) zzba.zzc().zzd(zzbhv.zzdB)).intValue(), TimeUnit.MILLISECONDS);
        } catch (InterruptedException | ExecutionException unused) {
            return Integer.toString(17);
        } catch (TimeoutException unused2) {
            return zzazn.zza(context, this.zzn.afmaVersion, zzc, true);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzazu
    public final String zzl(Context context) {
        return zzb(context, null);
    }

    protected final boolean zzm() {
        Context context = this.zzk;
        zzh zzhVar = new zzh(this);
        zzfwh zzfwhVar = this.zzj;
        return new zzfxy(this.zzk, zzfxe.zzb(context, zzfwhVar), zzhVar, ((Boolean) zzba.zzc().zzd(zzbhv.zzdl)).booleanValue()).zzd(1);
    }

    final /* synthetic */ void zzn(boolean z) {
        long jCurrentTimeMillis = System.currentTimeMillis();
        try {
            zzu(this.zzl, this.zzn, z, this.zzo).zzm();
        } catch (NullPointerException e) {
            this.zzj.zzc(2027, System.currentTimeMillis() - jCurrentTimeMillis, e);
        }
    }

    final /* synthetic */ zzfwh zzo() {
        return this.zzj;
    }

    protected final int zzp() {
        if (!this.zzg || this.zza) {
            return this.zzp;
        }
        return 1;
    }
}
