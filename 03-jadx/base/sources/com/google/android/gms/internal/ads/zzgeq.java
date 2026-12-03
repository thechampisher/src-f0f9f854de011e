package com.google.android.gms.internal.ads;

import android.app.UiModeManager;
import android.content.Context;
import android.content.pm.PackageManager;
import android.os.Build;
import com.google.common.util.concurrent.ListenableFuture;
import com.google.firebase.remoteconfig.FirebaseRemoteConfig;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Random;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgeq implements zzgeh, zzged, zzgew {
    private static final zzigr zza;
    private final Context zzb;
    private final zzgdl zzc;
    private final ExecutorService zzd;
    private final zzgde zze;
    private final boolean zzf;
    private final String zzg;
    private final long zzh;
    private final long zzi;
    private final double zzj;
    private final String zzk;
    private final long zzl;
    private final AtomicBoolean zzm = new AtomicBoolean(false);
    private final Object zzn = new Object();
    private final Object zzo = new Object();
    private final Object zzp = new Object();
    private final zzavz zzq = zzawa.zza();
    private final List zzr = new ArrayList();
    private boolean zzs = false;
    private final HashMap zzt = new HashMap();

    static {
        zzigq zzigqVarZzc = zzigr.zzc();
        zzigqVarZzc.zza(17);
        zza = (zzigr) zzigqVarZzc.zzbu();
    }

    public zzgeq(Context context, zzgdl zzgdlVar, ExecutorService executorService, zzgde zzgdeVar, Random random, String str, long j, long j2, double d, String str2, long j3) {
        this.zzb = context;
        this.zzc = zzgdlVar;
        this.zzd = executorService;
        this.zze = zzgdeVar;
        this.zzg = str;
        this.zzh = j;
        this.zzi = j2;
        this.zzj = d;
        this.zzk = str2;
        this.zzl = j3;
        this.zzf = random.nextDouble() < d;
    }

    @Override // com.google.android.gms.internal.ads.zzged
    public final ListenableFuture zza() {
        return zzhav.zze(new Runnable() { // from class: com.google.android.gms.internal.ads.zzgeo
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzf();
            }
        }, this.zzd);
    }

    @Override // com.google.android.gms.internal.ads.zzgeh
    public final void zzb(int i, long j, Throwable th, String str) {
        long jLongValue;
        Long lValueOf;
        if (this.zzf) {
            synchronized (this.zzo) {
                List list = this.zzr;
                synchronized (this.zzp) {
                    HashMap map = this.zzt;
                    Integer numValueOf = Integer.valueOf(i);
                    Long l = (Long) map.get(numValueOf);
                    if (l == null) {
                        l = 0L;
                    }
                    jLongValue = 1 + l.longValue();
                    lValueOf = Long.valueOf(jLongValue);
                    map.put(numValueOf, lValueOf);
                }
                lValueOf.getClass();
                list.add(new zzgen(i, j, th, str, jLongValue));
                if (!this.zzs) {
                    this.zzs = true;
                    this.zzc.zza(new Runnable() { // from class: com.google.android.gms.internal.ads.zzgep
                        @Override // java.lang.Runnable
                        public final /* synthetic */ void run() {
                            this.zza.zzd();
                        }
                    }, this.zzi);
                }
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzgew
    public final void zzc(zzgev zzgevVar) {
        synchronized (this.zzn) {
            this.zzq.zzj(zzgevVar.zza());
        }
    }

    final void zzd() {
        zzavz zzavzVar;
        zzgvm zzgvmVarZzq;
        String string;
        synchronized (this.zzn) {
            zzavzVar = (zzavz) this.zzq.clone();
        }
        synchronized (this.zzo) {
            List list = this.zzr;
            zzgvmVarZzq = zzgvm.zzq(list);
            list.clear();
            this.zzs = false;
        }
        int size = zzgvmVarZzq.size();
        int i = 0;
        int i2 = 0;
        while (i < size) {
            zzgen zzgenVar = (zzgen) zzgvmVarZzq.get(i);
            if (i2 >= this.zzh) {
                zze((zzawa) zzavzVar.zzbu());
                zzavzVar.zzb();
                i2 = 0;
            }
            zzawr zzawrVarZza = zzaws.zza();
            zzawrVarZza.zza(zzgenVar.zza);
            zzawrVarZza.zzb(zzgenVar.zzb);
            zzawrVarZza.zze(zzgenVar.zze);
            String str = zzgenVar.zzd;
            if (str != null) {
                zzawrVarZza.zzf(str);
            }
            Throwable th = zzgenVar.zzc;
            zzawrVarZza.zzg(th == null ? 2 : 3);
            if (th != null) {
                zzawrVarZza.zzc(th.getClass().getName());
                try {
                    StringWriter stringWriter = new StringWriter();
                    try {
                        PrintWriter printWriter = new PrintWriter(stringWriter);
                        try {
                            th.printStackTrace(printWriter);
                            string = stringWriter.toString();
                            printWriter.close();
                            stringWriter.close();
                        } catch (Throwable th2) {
                            try {
                                printWriter.close();
                            } catch (Throwable th3) {
                                th2.addSuppressed(th3);
                            }
                            throw th2;
                        }
                    } catch (Throwable th4) {
                        try {
                            stringWriter.close();
                        } catch (Throwable th5) {
                            th4.addSuppressed(th5);
                        }
                        throw th4;
                    }
                } catch (IOException unused) {
                    string = "";
                }
                zzawrVarZza.zzd(string);
            }
            zzavzVar.zza((zzaws) zzawrVarZza.zzbu());
            i++;
            i2++;
        }
        if (i2 > 0) {
            zze((zzawa) zzavzVar.zzbu());
            zzavzVar.zzb();
        }
    }

    protected final void zze(zzawa zzawaVar) {
        try {
            zzgel zzgelVarZza = zzgem.zza();
            zzgelVarZza.zzb(zza);
            zzgej zzgejVarZza = zzgek.zza();
            zzgejVarZza.zza(zzawaVar);
            zzgelVarZza.zza((zzgek) zzgejVarZza.zzbu());
            this.zze.zzb(this.zzg, ((zzgem) zzgelVarZza.zzbu()).zzaN(), "application/x-protobuf");
        } catch (RuntimeException unused) {
        }
    }

    final /* synthetic */ void zzf() {
        int i;
        if (!this.zzf || this.zzm.getAndSet(true)) {
            return;
        }
        Context context = this.zzb;
        String str = this.zzk;
        double d = this.zzj;
        long j = this.zzl;
        Locale locale = Locale.getDefault();
        zzavz zzavzVarZza = zzawa.zza();
        zzavzVarZza.zzc(Build.VERSION.SDK_INT);
        zzavzVarZza.zzd(Build.MODEL);
        zzavzVarZza.zze(locale.getLanguage());
        zzavzVarZza.zzf(locale.getCountry());
        zzavzVarZza.zzi(str);
        zzavzVarZza.zzg(context.getPackageName());
        zzavzVarZza.zzl(j);
        if (d > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
            zzavzVarZza.zzk((int) (1.0d / d));
        }
        PackageManager packageManager = context.getPackageManager();
        try {
            zzavzVarZza.zzh(packageManager.getPackageInfo(context.getPackageName(), 0).versionCode);
        } catch (Exception unused) {
        }
        try {
            if (packageManager.hasSystemFeature("android.hardware.type.automotive")) {
                i = 5;
            } else if (packageManager.hasSystemFeature("android.hardware.type.watch")) {
                i = 4;
            } else if (packageManager.hasSystemFeature("android.hardware.type.pc")) {
                i = 7;
            } else {
                UiModeManager uiModeManager = (UiModeManager) context.getSystemService("uimode");
                i = (uiModeManager == null || uiModeManager.getCurrentModeType() != 4) ? 2 : 6;
            }
            zzavzVarZza.zzm(i);
        } catch (RuntimeException unused2) {
        }
        zzawa zzawaVar = (zzawa) zzavzVarZza.zzbu();
        synchronized (this.zzn) {
            this.zzq.zzbo(zzawaVar);
        }
    }
}
