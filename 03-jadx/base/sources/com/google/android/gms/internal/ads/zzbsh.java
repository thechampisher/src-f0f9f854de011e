package com.google.android.gms.internal.ads;

import java.util.ArrayList;
import java.util.Objects;
import java.util.concurrent.TimeoutException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbsh implements Runnable {
    final /* synthetic */ zzbsy zza;
    final /* synthetic */ zzbru zzb;
    final /* synthetic */ ArrayList zzc;
    final /* synthetic */ long zzd;
    final /* synthetic */ zzbsz zze;

    zzbsh(zzbsz zzbszVar, zzbsy zzbsyVar, zzbru zzbruVar, ArrayList arrayList, long j) {
        this.zza = zzbsyVar;
        this.zzb = zzbruVar;
        this.zzc = arrayList;
        this.zzd = j;
        Objects.requireNonNull(zzbszVar);
        this.zze = zzbszVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        String string;
        com.google.android.gms.ads.internal.util.zze.zza("loadJavascriptEngine > ADMOB_UI_HANDLER.postDelayed: Trying to acquire lock");
        zzbsz zzbszVar = this.zze;
        synchronized (zzbszVar.zzg()) {
            com.google.android.gms.ads.internal.util.zze.zza("loadJavascriptEngine > ADMOB_UI_HANDLER.postDelayed: Lock acquired");
            zzbsy zzbsyVar = this.zza;
            if (zzbsyVar.zzi() != -1 && zzbsyVar.zzi() != 1) {
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziF)).booleanValue()) {
                    zzbsyVar.zzh(new TimeoutException("Unable to fully load JS engine."), "SdkJavascriptFactory.loadJavascriptEngine.Runnable");
                } else {
                    zzbsyVar.zzg();
                }
                zzhbf zzhbfVar = zzcew.zzf;
                final zzbru zzbruVar = this.zzb;
                Objects.requireNonNull(zzbruVar);
                zzhbfVar.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzbsg
                    @Override // java.lang.Runnable
                    public final /* synthetic */ void run() {
                        zzbruVar.zzj();
                    }
                });
                String strValueOf = String.valueOf(com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zze));
                int iZzi = zzbsyVar.zzi();
                int iZzk = zzbszVar.zzk();
                ArrayList arrayList = this.zzc;
                if (arrayList.isEmpty()) {
                    string = ". Still waiting for the engine to be loaded";
                } else {
                    String strValueOf2 = String.valueOf(arrayList.get(0));
                    StringBuilder sb = new StringBuilder(String.valueOf(strValueOf2).length() + 88);
                    sb.append(". While waiting for the /jsLoaded gmsg, observed the loadNewJavascriptEngine latency is ");
                    sb.append(strValueOf2);
                    string = sb.toString();
                }
                long jCurrentTimeMillis = com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis() - this.zzd;
                StringBuilder sb2 = new StringBuilder(String.valueOf(strValueOf).length() + 107 + String.valueOf(iZzi).length() + 36 + String.valueOf(iZzk).length() + string.length() + 39 + String.valueOf(jCurrentTimeMillis).length() + 26);
                sb2.append("Could not finish the full JS engine loading in ");
                sb2.append(strValueOf);
                sb2.append(" ms. JS engine session reference status(fullLoadTimeout) is ");
                sb2.append(iZzi);
                sb2.append(". Update status(fullLoadTimeout) is ");
                sb2.append(iZzk);
                sb2.append(string);
                sb2.append(" ms. Total latency(fullLoadTimeout) is ");
                sb2.append(jCurrentTimeMillis);
                sb2.append(" ms at timeout. Rejecting.");
                com.google.android.gms.ads.internal.util.zze.zza(sb2.toString());
                com.google.android.gms.ads.internal.util.zze.zza("loadJavascriptEngine > ADMOB_UI_HANDLER.postDelayed: Lock released");
                return;
            }
            com.google.android.gms.ads.internal.util.zze.zza("loadJavascriptEngine > ADMOB_UI_HANDLER.postDelayed: Lock released, the promise is already settled");
        }
    }
}
