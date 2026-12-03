package com.google.android.gms.internal.ads;

import android.content.Context;
import android.text.TextUtils;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import java.util.ArrayList;
import java.util.Objects;
import java.util.concurrent.TimeoutException;
import javax.annotation.ParametersAreNonnullByDefault;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
@ParametersAreNonnullByDefault
public final class zzbsz {
    private final Context zzb;
    private final String zzc;
    private final VersionInfoParcel zzd;
    private final zzfpm zze;
    private final com.google.android.gms.ads.internal.util.zzbc zzf;
    private final com.google.android.gms.ads.internal.util.zzbc zzg;
    private zzbsy zzh;
    private final Object zza = new Object();
    private int zzi = 1;

    public zzbsz(Context context, VersionInfoParcel versionInfoParcel, String str, com.google.android.gms.ads.internal.util.zzbc zzbcVar, com.google.android.gms.ads.internal.util.zzbc zzbcVar2, zzfpm zzfpmVar) {
        this.zzc = str;
        this.zzb = context.getApplicationContext();
        this.zzd = versionInfoParcel;
        this.zze = zzfpmVar;
        this.zzf = zzbcVar;
        this.zzg = zzbcVar2;
    }

    protected final zzbsy zza(zzazz zzazzVar) {
        zzfoz zzfozVarZzn = zzfoz.zzn(this.zzb, 6);
        zzfozVarZzn.zza();
        final zzbsy zzbsyVar = new zzbsy(this.zzg);
        com.google.android.gms.ads.internal.util.zze.zza("loadJavascriptEngine > Before UI_THREAD_EXECUTOR");
        final zzazz zzazzVar2 = null;
        zzcew.zzf.execute(new Runnable(zzazzVar2, zzbsyVar) { // from class: com.google.android.gms.internal.ads.zzbsp
            private final /* synthetic */ zzbsy zzb;

            {
                this.zzb = zzbsyVar;
            }

            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzd(null, this.zzb);
            }
        });
        com.google.android.gms.ads.internal.util.zze.zza("loadNewJavascriptEngine: Promise created");
        zzbsyVar.zze(new zzbsi(this, zzbsyVar, zzfozVarZzn), new zzbsj(this, zzbsyVar, zzfozVarZzn));
        return zzbsyVar;
    }

    public final zzbst zzb(zzazz zzazzVar) {
        com.google.android.gms.ads.internal.util.zze.zza("getEngine: Trying to acquire lock");
        Object obj = this.zza;
        synchronized (obj) {
            com.google.android.gms.ads.internal.util.zze.zza("getEngine: Lock acquired");
            com.google.android.gms.ads.internal.util.zze.zza("refreshIfDestroyed: Trying to acquire lock");
            synchronized (obj) {
                com.google.android.gms.ads.internal.util.zze.zza("refreshIfDestroyed: Lock acquired");
                zzbsy zzbsyVar = this.zzh;
                if (zzbsyVar != null && this.zzi == 0) {
                    zzbsyVar.zze(new zzcff() { // from class: com.google.android.gms.internal.ads.zzbsl
                        @Override // com.google.android.gms.internal.ads.zzcff
                        public final /* synthetic */ void zza(Object obj2) {
                            this.zza.zze((zzbru) obj2);
                        }
                    }, zzbsm.zza);
                }
            }
        }
        com.google.android.gms.ads.internal.util.zze.zza("refreshIfDestroyed: Lock released");
        zzbsy zzbsyVar2 = this.zzh;
        if (zzbsyVar2 != null && zzbsyVar2.zzi() != -1) {
            int i = this.zzi;
            if (i == 0) {
                com.google.android.gms.ads.internal.util.zze.zza("getEngine (NO_UPDATE): Lock released");
                return this.zzh.zza();
            }
            if (i != 1) {
                com.google.android.gms.ads.internal.util.zze.zza("getEngine (UPDATING): Lock released");
                return this.zzh.zza();
            }
            this.zzi = 2;
            zza(null);
            com.google.android.gms.ads.internal.util.zze.zza("getEngine (PENDING_UPDATE): Lock released");
            return this.zzh.zza();
        }
        this.zzi = 2;
        this.zzh = zza(null);
        com.google.android.gms.ads.internal.util.zze.zza("getEngine (NULL or REJECTED): Lock released");
        return this.zzh.zza();
    }

    public final void zzc() {
        zzbsy zzbsyVar = this.zzh;
        if (zzbsyVar != null) {
            zzbsyVar.zzc();
            this.zzh = null;
        }
    }

    final /* synthetic */ void zzd(zzazz zzazzVar, final zzbsy zzbsyVar) {
        final long jCurrentTimeMillis = com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis();
        final ArrayList arrayList = new ArrayList();
        try {
            com.google.android.gms.ads.internal.util.zze.zza("loadJavascriptEngine > Before createJavascriptEngine");
            final zzbsc zzbscVar = new zzbsc(this.zzb, this.zzd, null, null);
            com.google.android.gms.ads.internal.util.zze.zza("loadJavascriptEngine > After createJavascriptEngine");
            com.google.android.gms.ads.internal.util.zze.zza("loadJavascriptEngine > Before setting new engine loaded listener");
            zzbscVar.zzi(new zzbrt() { // from class: com.google.android.gms.internal.ads.zzbsn
                @Override // com.google.android.gms.internal.ads.zzbrt
                public final /* synthetic */ void zza() {
                    long jCurrentTimeMillis2 = com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis();
                    final long j = jCurrentTimeMillis;
                    final ArrayList arrayList2 = arrayList;
                    arrayList2.add(Long.valueOf(jCurrentTimeMillis2 - j));
                    String strValueOf = String.valueOf(arrayList2.get(0));
                    StringBuilder sb = new StringBuilder(String.valueOf(strValueOf).length() + 52);
                    sb.append("LoadNewJavascriptEngine(onEngLoaded) latency is ");
                    sb.append(strValueOf);
                    sb.append(" ms.");
                    com.google.android.gms.ads.internal.util.zze.zza(sb.toString());
                    zzfzn zzfznVar = com.google.android.gms.ads.internal.util.zzs.zza;
                    final zzbsz zzbszVar = this.zza;
                    final zzbsy zzbsyVar2 = zzbsyVar;
                    final zzbru zzbruVar = zzbscVar;
                    zzfznVar.postDelayed(new Runnable() { // from class: com.google.android.gms.internal.ads.zzbso
                        @Override // java.lang.Runnable
                        public final /* synthetic */ void run() {
                            zzbszVar.zzf(zzbsyVar2, zzbruVar, arrayList2, j);
                        }
                    }, ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzd)).intValue());
                }
            });
            com.google.android.gms.ads.internal.util.zze.zza("loadJavascriptEngine > Before registering GmsgHandler for /jsLoaded");
            zzbscVar.zzm("/jsLoaded", new zzbse(this, jCurrentTimeMillis, zzbsyVar, zzbscVar));
            com.google.android.gms.ads.internal.util.zzbv zzbvVar = new com.google.android.gms.ads.internal.util.zzbv();
            zzbsf zzbsfVar = new zzbsf(this, null, zzbscVar, zzbvVar);
            zzbvVar.zzb(zzbsfVar);
            com.google.android.gms.ads.internal.util.zze.zza("loadJavascriptEngine > Before registering GmsgHandler for /requestReload");
            if (!((Boolean) zzbjv.zzd.zze()).booleanValue() || TextUtils.equals(this.zzb.getPackageName(), "com.google.android.gms")) {
                zzbscVar.zzm("/requestReload", zzbsfVar);
            }
            String str = this.zzc;
            String.valueOf(str);
            com.google.android.gms.ads.internal.util.zze.zza("loadJavascriptEngine > javascriptPath: ".concat(String.valueOf(str)));
            if (str.endsWith(".js")) {
                com.google.android.gms.ads.internal.util.zze.zza("loadJavascriptEngine > Before newEngine.loadJavascript");
                zzbscVar.zzf(str);
                com.google.android.gms.ads.internal.util.zze.zza("loadJavascriptEngine > After newEngine.loadJavascript");
            } else if (str.startsWith("<html>")) {
                com.google.android.gms.ads.internal.util.zze.zza("loadJavascriptEngine > Before newEngine.loadHtml");
                zzbscVar.zzh(str);
                com.google.android.gms.ads.internal.util.zze.zza("loadJavascriptEngine > After newEngine.loadHtml");
            } else {
                com.google.android.gms.ads.internal.util.zze.zza("loadJavascriptEngine > Before newEngine.loadHtmlWrapper");
                zzbscVar.zzg(str);
                com.google.android.gms.ads.internal.util.zze.zza("loadJavascriptEngine > After newEngine.loadHtmlWrapper");
            }
            com.google.android.gms.ads.internal.util.zze.zza("loadJavascriptEngine > Before calling ADMOB_UI_HANDLER.postDelayed");
            com.google.android.gms.ads.internal.util.zzs.zza.postDelayed(new zzbsh(this, zzbsyVar, zzbscVar, arrayList, jCurrentTimeMillis), ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zze)).intValue());
        } catch (Throwable th) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzg("Error creating webview.", th);
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziF)).booleanValue()) {
                zzbsyVar.zzh(th, "SdkJavascriptFactory.loadJavascriptEngine.createJavascriptEngine");
                return;
            }
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziH)).booleanValue()) {
                com.google.android.gms.ads.internal.zzt.zzh().zzh(th, "SdkJavascriptFactory.loadJavascriptEngine");
                zzbsyVar.zzg();
            } else {
                com.google.android.gms.ads.internal.zzt.zzh().zzg(th, "SdkJavascriptFactory.loadJavascriptEngine");
                zzbsyVar.zzg();
            }
        }
    }

    final /* synthetic */ void zze(zzbru zzbruVar) {
        if (zzbruVar.zzk()) {
            this.zzi = 1;
        }
    }

    final /* synthetic */ void zzf(zzbsy zzbsyVar, final zzbru zzbruVar, ArrayList arrayList, long j) {
        com.google.android.gms.ads.internal.util.zze.zza("loadJavascriptEngine > newEngine.setLoadedListener(postDelayed): Trying to acquire lock");
        synchronized (this.zza) {
            com.google.android.gms.ads.internal.util.zze.zza("loadJavascriptEngine > newEngine.setLoadedListener(postDelayed): Lock acquired");
            if (zzbsyVar.zzi() != -1 && zzbsyVar.zzi() != 1) {
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziF)).booleanValue()) {
                    zzbsyVar.zzh(new TimeoutException("Unable to receive /jsLoaded GMSG."), "SdkJavascriptFactory.loadJavascriptEngine.setLoadedListener");
                } else {
                    zzbsyVar.zzg();
                }
                zzhbf zzhbfVar = zzcew.zzf;
                Objects.requireNonNull(zzbruVar);
                zzhbfVar.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzbsk
                    @Override // java.lang.Runnable
                    public final /* synthetic */ void run() {
                        zzbruVar.zzj();
                    }
                });
                String strValueOf = String.valueOf(com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzd));
                int iZzi = zzbsyVar.zzi();
                int i = this.zzi;
                String strValueOf2 = String.valueOf(arrayList.get(0));
                long jCurrentTimeMillis = com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis() - j;
                StringBuilder sb = new StringBuilder(String.valueOf(strValueOf).length() + 94 + String.valueOf(iZzi).length() + 39 + String.valueOf(i).length() + 57 + String.valueOf(strValueOf2).length() + 42 + String.valueOf(jCurrentTimeMillis).length() + 15);
                sb.append("Could not receive /jsLoaded in ");
                sb.append(strValueOf);
                sb.append(" ms. JS engine session reference status(onEngLoadedTimeout) is ");
                sb.append(iZzi);
                sb.append(". Update status(onEngLoadedTimeout) is ");
                sb.append(i);
                sb.append(". LoadNewJavascriptEngine(onEngLoadedTimeout) latency is ");
                sb.append(strValueOf2);
                sb.append(" ms. Total latency(onEngLoadedTimeout) is ");
                sb.append(jCurrentTimeMillis);
                sb.append(" ms. Rejecting.");
                com.google.android.gms.ads.internal.util.zze.zza(sb.toString());
                com.google.android.gms.ads.internal.util.zze.zza("loadJavascriptEngine > newEngine.setLoadedListener(postDelayed): Lock released");
                return;
            }
            com.google.android.gms.ads.internal.util.zze.zza("loadJavascriptEngine > newEngine.setLoadedListener(postDelayed): Lock released, the promise is already settled");
        }
    }

    final /* synthetic */ Object zzg() {
        return this.zza;
    }

    final /* synthetic */ zzfpm zzh() {
        return this.zze;
    }

    final /* synthetic */ zzbsy zzi() {
        return this.zzh;
    }

    final /* synthetic */ void zzj(zzbsy zzbsyVar) {
        this.zzh = zzbsyVar;
    }

    final /* synthetic */ int zzk() {
        return this.zzi;
    }

    final /* synthetic */ void zzl(int i) {
        this.zzi = i;
    }
}
