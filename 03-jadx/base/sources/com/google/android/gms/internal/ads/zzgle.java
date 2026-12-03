package com.google.android.gms.internal.ads;

import android.app.Activity;
import android.content.Context;
import android.view.InputEvent;
import android.view.View;
import androidx.exifinterface.media.ExifInterface;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgle implements zzgkf {
    private final zzgnx zza;
    private final zzgni zzb;
    private final ExecutorService zzc;
    private final zzgoc zzd;
    private final zzgph zze;
    private final Object zzf = new Object();
    private final String zzg;
    private final long zzh;
    private final long zzi;
    private final boolean zzj;
    private final boolean zzk;
    private zzgld zzl;

    zzgle(zzimj zzimjVar, zzgnx zzgnxVar, zzgni zzgniVar, zzgoc zzgocVar, zzgph zzgphVar, zzgcf zzgcfVar, ExecutorService executorService) {
        this.zza = zzgnxVar;
        this.zzb = zzgniVar;
        this.zzc = executorService;
        this.zzd = zzgocVar;
        this.zze = zzgphVar;
        this.zzg = zzgcfVar.zzd();
        this.zzh = zzgcfVar.zzm();
        this.zzi = zzgcfVar.zzl();
        this.zzj = zzgcfVar.zzb();
        this.zzk = zzgcfVar.zzc();
    }

    private final ListenableFuture zzs() {
        return zzhav.zzk(this.zzb.zzf(), new zzgsa() { // from class: com.google.android.gms.internal.ads.zzgky
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj) {
                this.zza.zzo((byte[]) obj);
                return null;
            }
        }, zzhbm.zza());
    }

    private final void zzt(zzauh zzauhVar, byte[] bArr, boolean z) {
        zzgpf zzgpfVarZza = this.zze.zza(20102);
        try {
            try {
                zzgpfVarZza.zza();
                synchronized (this.zzf) {
                    this.zzl = zzgld.zza(zzauhVar, bArr, z);
                }
                zzgpfVarZza.zzc();
            } catch (zzauf e) {
                e = e;
                zzgpfVarZza.zzb(e);
                throw new zzgkg(2, e);
            } catch (zzauj e2) {
                e = e2;
                zzgpfVarZza.zzb(e);
                throw new zzgkg(2, e);
            } catch (Throwable th) {
                zzgpfVarZza.zzb(th);
                throw th;
            }
        } catch (Throwable th2) {
            zzgpfVarZza.zzc();
            throw th2;
        }
    }

    private final String zzu(Map map) throws zzauf, zzauj {
        String strZzb;
        zzgph zzgphVar = this.zze;
        zzgpf zzgpfVarZza = zzgphVar.zza(20110);
        try {
            zzgpfVarZza.zza();
            synchronized (this.zzf) {
                zzgld zzgldVar = this.zzl;
                if (zzgldVar == null) {
                    zzgphVar.zzb(20109);
                    strZzb = "";
                } else {
                    strZzb = zzgldVar.zzb(map);
                }
            }
            zzgpfVarZza.zzc();
            return strZzb;
        } catch (Throwable th) {
            try {
                zzgpfVarZza.zzb(th);
                throw th;
            } catch (Throwable th2) {
                zzgpfVarZza.zzc();
                throw th2;
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzgkf
    public final String zza() {
        synchronized (this.zzf) {
            zzgld zzgldVar = this.zzl;
            if (zzgldVar == null) {
                return "3.856415045.-1";
            }
            return zzgldVar.zzd();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzgkf
    public final ListenableFuture zzb() {
        if (this.zzk) {
            return zzs();
        }
        zzhan zzhanVarZzw = zzhan.zzw(this.zzb.zzb());
        ExecutorService executorService = this.zzc;
        return (zzhan) zzhav.zzh((zzhan) zzhav.zzj((zzhan) zzhav.zzg(zzhanVarZzw, Throwable.class, zzglc.zza, executorService), new zzhad() { // from class: com.google.android.gms.internal.ads.zzgks
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzi((zzgeu) obj);
            }
        }, executorService), Throwable.class, new zzhad() { // from class: com.google.android.gms.internal.ads.zzgkt
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzj((Throwable) obj);
            }
        }, zzhbm.zza());
    }

    @Override // com.google.android.gms.internal.ads.zzgkf
    public final ListenableFuture zzc(final Context context) {
        return zzhav.zzd(new Callable() { // from class: com.google.android.gms.internal.ads.zzgku
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return this.zza.zzk(context);
            }
        }, this.zzc);
    }

    @Override // com.google.android.gms.internal.ads.zzgkf
    public final ListenableFuture zzd(final Context context, String str, final View view, final Activity activity) {
        final String str2 = null;
        return zzhav.zzd(new Callable(context, str2, view, activity) { // from class: com.google.android.gms.internal.ads.zzgkv
            private final /* synthetic */ Context zzb;
            private final /* synthetic */ View zzc;
            private final /* synthetic */ Activity zzd;

            {
                this.zzc = view;
                this.zzd = activity;
            }

            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return this.zza.zzl(this.zzb, null, this.zzc, this.zzd);
            }
        }, this.zzc);
    }

    @Override // com.google.android.gms.internal.ads.zzgkf
    public final ListenableFuture zze(final Context context, final String str, final View view, Activity activity) {
        final Activity activity2 = null;
        return zzhav.zzd(new Callable(context, str, view, activity2) { // from class: com.google.android.gms.internal.ads.zzgkw
            private final /* synthetic */ Context zzb;
            private final /* synthetic */ String zzc;
            private final /* synthetic */ View zzd;

            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return this.zza.zzm(this.zzb, this.zzc, this.zzd, null);
            }
        }, this.zzc);
    }

    @Override // com.google.android.gms.internal.ads.zzgkf
    public final void zzf(InputEvent inputEvent) {
        try {
            synchronized (this.zzf) {
                zzgld zzgldVar = this.zzl;
                if (zzgldVar != null) {
                    HashMap map = new HashMap();
                    map.put("evt", inputEvent);
                    zzgldVar.zzc(map);
                } else {
                    this.zze.zzb(20105);
                }
            }
        } catch (zzauf | zzauj e) {
            this.zze.zzd(20104, e);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzgkf
    public final int zzg() {
        return 4;
    }

    /* JADX WARN: Code duplicated, block: B:46:0x008a A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:50:0x00a7  */
    /* JADX WARN: Code duplicated, block: B:70:0x00ce  */
    /* JADX WARN: Multi-variable type inference failed */
    final void zzh(Map map) {
        String strZzb;
        zzgpf zzgpfVarZza;
        String str;
        map.put("v", this.zzg);
        ListenableFuture listenableFuture = (ListenableFuture) map.get("gs");
        ListenableFuture listenableFuture2 = (ListenableFuture) map.get("ai");
        byte[] bArrZzaN = null;
        long jZzd = -1;
        if (listenableFuture != null) {
            zzgpf zzgpfVarZza2 = this.zze.zza(20107);
            try {
                try {
                    zzgpfVarZza2.zza();
                    zzaxw zzaxwVar = (zzaxw) listenableFuture.get(this.zzi, TimeUnit.MILLISECONDS);
                    if (zzaxwVar != null) {
                        bArrZzaN = zzaxwVar.zzh().zzaN();
                        strZzb = zzaxwVar.zzb().length() > 1 ? zzaxwVar.zzb() : ExifInterface.LONGITUDE_EAST;
                        try {
                            if (zzaxwVar.zzc()) {
                                jZzd = zzaxwVar.zzd();
                            }
                        } catch (ClassCastException e) {
                            e = e;
                            zzgpfVarZza2.zzb(e);
                        } catch (InterruptedException e2) {
                            e = e2;
                            zzgpfVarZza2.zzb(e);
                        } catch (ExecutionException e3) {
                            e = e3;
                            Throwable cause = e.getCause();
                            if (cause != null) {
                                e = cause;
                            }
                            zzgpfVarZza2.zzb(e);
                        } catch (TimeoutException e4) {
                            e = e4;
                            zzgpfVarZza2.zzb(e);
                        }
                    } else {
                        strZzb = ExifInterface.LONGITUDE_EAST;
                    }
                } catch (Throwable th) {
                    zzgpfVarZza2.zzc();
                    throw th;
                }
            } catch (ClassCastException e5) {
                e = e5;
                strZzb = ExifInterface.LONGITUDE_EAST;
                zzgpfVarZza2.zzb(e);
                zzgpfVarZza2.zzc();
                if (strZzb.equals(ExifInterface.LONGITUDE_EAST)) {
                    zzgpfVarZza = this.zze.zza(20108);
                    try {
                        try {
                            zzgpfVarZza.zza();
                            str = (String) listenableFuture2.get(this.zzh, TimeUnit.MILLISECONDS);
                            if (true != zzgta.zzc(str)) {
                                strZzb = str;
                            }
                        } catch (ClassCastException e6) {
                            e = e6;
                            zzgpfVarZza.zzb(e);
                        } catch (InterruptedException e7) {
                            e = e7;
                            zzgpfVarZza.zzb(e);
                        } catch (ExecutionException e8) {
                            e = e8;
                            Throwable cause2 = e.getCause();
                            if (cause2 != null) {
                                e = cause2;
                            }
                            zzgpfVarZza.zzb(e);
                        } catch (TimeoutException e9) {
                            e = e9;
                            zzgpfVarZza.zzb(e);
                        }
                        zzgpfVarZza.zzc();
                    } catch (Throwable th2) {
                        zzgpfVarZza.zzc();
                        throw th2;
                    }
                }
                map.put("int", strZzb);
                if (bArrZzaN != null) {
                    map.put("att", bArrZzaN);
                }
                map.put("gv", Long.valueOf(jZzd));
            } catch (InterruptedException e10) {
                e = e10;
                strZzb = ExifInterface.LONGITUDE_EAST;
                zzgpfVarZza2.zzb(e);
                zzgpfVarZza2.zzc();
                if (strZzb.equals(ExifInterface.LONGITUDE_EAST)) {
                    zzgpfVarZza = this.zze.zza(20108);
                    zzgpfVarZza.zza();
                    str = (String) listenableFuture2.get(this.zzh, TimeUnit.MILLISECONDS);
                    if (true != zzgta.zzc(str)) {
                        strZzb = str;
                    }
                    zzgpfVarZza.zzc();
                }
                map.put("int", strZzb);
                if (bArrZzaN != null) {
                    map.put("att", bArrZzaN);
                }
                map.put("gv", Long.valueOf(jZzd));
            } catch (ExecutionException e11) {
                e = e11;
                strZzb = ExifInterface.LONGITUDE_EAST;
            } catch (TimeoutException e12) {
                e = e12;
                strZzb = ExifInterface.LONGITUDE_EAST;
                zzgpfVarZza2.zzb(e);
                zzgpfVarZza2.zzc();
                if (strZzb.equals(ExifInterface.LONGITUDE_EAST)) {
                    zzgpfVarZza = this.zze.zza(20108);
                    zzgpfVarZza.zza();
                    str = (String) listenableFuture2.get(this.zzh, TimeUnit.MILLISECONDS);
                    if (true != zzgta.zzc(str)) {
                        strZzb = str;
                    }
                    zzgpfVarZza.zzc();
                }
                map.put("int", strZzb);
                if (bArrZzaN != null) {
                    map.put("att", bArrZzaN);
                }
                map.put("gv", Long.valueOf(jZzd));
            }
            zzgpfVarZza2.zzc();
        } else {
            strZzb = ExifInterface.LONGITUDE_EAST;
        }
        if (strZzb.equals(ExifInterface.LONGITUDE_EAST) && listenableFuture2 != null) {
            zzgpfVarZza = this.zze.zza(20108);
            zzgpfVarZza.zza();
            str = (String) listenableFuture2.get(this.zzh, TimeUnit.MILLISECONDS);
            if (true != zzgta.zzc(str)) {
                strZzb = str;
            }
            zzgpfVarZza.zzc();
        }
        map.put("int", strZzb);
        if (bArrZzaN != null) {
            map.put("att", bArrZzaN);
        }
        map.put("gv", Long.valueOf(jZzd));
    }

    final /* synthetic */ ListenableFuture zzi(zzgeu zzgeuVar) {
        if (this.zza.zzb(zzgeuVar)) {
            return zzhav.zzk(this.zzb.zze(), new zzgsa() { // from class: com.google.android.gms.internal.ads.zzgkx
                @Override // com.google.android.gms.internal.ads.zzgsa
                public final /* synthetic */ Object apply(Object obj) {
                    this.zza.zzn((byte[]) obj);
                    return null;
                }
            }, zzhbm.zza());
        }
        this.zze.zzb(20103);
        throw new zzgkg(1);
    }

    final /* synthetic */ ListenableFuture zzj(Throwable th) {
        return this.zzj ? zzs() : zzhav.zzc(th);
    }

    final /* synthetic */ String zzk(final Context context) throws zzauf, zzauj {
        final HashMap map = new HashMap();
        this.zze.zzf(20106, new Runnable() { // from class: com.google.android.gms.internal.ads.zzgkz
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzp(map, context);
            }
        });
        String strZzu = zzu(map);
        map.clear();
        return strZzu;
    }

    final /* synthetic */ String zzl(final Context context, String str, final View view, final Activity activity) throws zzauf, zzauj {
        final HashMap map = new HashMap();
        final String str2 = null;
        this.zze.zzf(20106, new Runnable(map, context, view, activity, str2) { // from class: com.google.android.gms.internal.ads.zzgla
            private final /* synthetic */ Map zzb;
            private final /* synthetic */ Context zzc;
            private final /* synthetic */ View zzd;
            private final /* synthetic */ Activity zze;

            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzq(this.zzb, this.zzc, this.zzd, this.zze, null);
            }
        });
        String strZzu = zzu(map);
        map.clear();
        return strZzu;
    }

    final /* synthetic */ String zzm(final Context context, final String str, final View view, Activity activity) throws zzauf, zzauj {
        final HashMap map = new HashMap();
        final Activity activity2 = null;
        this.zze.zzf(20106, new Runnable(map, context, view, activity2, str) { // from class: com.google.android.gms.internal.ads.zzglb
            private final /* synthetic */ Map zzb;
            private final /* synthetic */ Context zzc;
            private final /* synthetic */ View zzd;
            private final /* synthetic */ String zze;

            {
                this.zze = str;
            }

            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzr(this.zzb, this.zzc, this.zzd, null, this.zze);
            }
        });
        String strZzu = zzu(map);
        map.clear();
        return strZzu;
    }

    final /* synthetic */ Void zzn(byte[] bArr) {
        zzt(zzglh.zzc(), bArr, false);
        return null;
    }

    final /* synthetic */ Void zzo(byte[] bArr) {
        zzt(zzglh.zzc(), bArr, true);
        return null;
    }

    final /* synthetic */ void zzp(Map map, Context context) {
        map.putAll(this.zzd.zzb());
        zzh(map);
        map.put("f", "q");
        map.put("ctx", context);
    }

    final /* synthetic */ void zzq(Map map, Context context, View view, Activity activity, String str) {
        map.putAll(this.zzd.zzc(context, view));
        zzh(map);
        map.put("f", "v");
        map.put("ctx", context);
        map.put("view", view);
        map.put("act", activity);
        map.put("bds", null);
    }

    final /* synthetic */ void zzr(Map map, Context context, View view, Activity activity, String str) {
        map.putAll(this.zzd.zzd());
        zzh(map);
        map.put("f", "c");
        map.put("ctx", context);
        map.put("view", view);
        map.put("act", null);
        map.put("bds", str);
    }
}
