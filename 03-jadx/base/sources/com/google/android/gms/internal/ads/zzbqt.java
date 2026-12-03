package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.Binder;
import android.os.ParcelFileDescriptor;
import android.os.Parcelable;
import com.google.common.util.concurrent.ListenableFuture;
import com.google.mlkit.nl.translate.TranslateLanguage;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbqt implements zzash {
    private volatile zzbqg zza;
    private final Context zzb;

    public zzbqt(Context context) {
        this.zzb = context;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.google.android.gms.internal.ads.zzash
    public final zzask zza(zzaso zzasoVar) throws zzasx {
        Parcelable.Creator<zzbqh> creator = zzbqh.CREATOR;
        Map mapZzm = zzasoVar.zzm();
        int size = mapZzm.size();
        String[] strArr = new String[size];
        String[] strArr2 = new String[size];
        int i = 0;
        for (Map.Entry entry : mapZzm.entrySet()) {
            strArr[i] = (String) entry.getKey();
            strArr2[i] = (String) entry.getValue();
            i++;
        }
        zzbqh zzbqhVar = new zzbqh(zzasoVar.zzh(), strArr, strArr2);
        long jElapsedRealtime = com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime();
        try {
            zzcfb zzcfbVar = new zzcfb();
            this.zza = new zzbqg(this.zzb, com.google.android.gms.ads.internal.zzt.zzs().zza(), new zzbqr(this, zzcfbVar), new zzbqs(this, zzcfbVar));
            this.zza.checkAvailabilityAndConnect();
            zzbqp zzbqpVar = new zzbqp(this, zzbqhVar);
            zzhbf zzhbfVar = zzcew.zza;
            ListenableFuture listenableFutureZzi = zzhav.zzi(zzhav.zzj(zzcfbVar, zzbqpVar, zzhbfVar), ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzfs)).intValue(), TimeUnit.MILLISECONDS, zzcew.zzd);
            listenableFutureZzi.addListener(new zzbqq(this), zzhbfVar);
            ParcelFileDescriptor parcelFileDescriptor = (ParcelFileDescriptor) listenableFutureZzi.get();
            long jElapsedRealtime2 = com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime() - jElapsedRealtime;
            StringBuilder sb = new StringBuilder(String.valueOf(jElapsedRealtime2).length() + 32);
            sb.append("Http assets remote cache took ");
            sb.append(jElapsedRealtime2);
            sb.append(TranslateLanguage.MALAY);
            com.google.android.gms.ads.internal.util.zze.zza(sb.toString());
            zzbqj zzbqjVar = (zzbqj) new zzcag(parcelFileDescriptor).zza(zzbqj.CREATOR);
            if (zzbqjVar == null) {
                return null;
            }
            if (zzbqjVar.zza) {
                throw new zzasx(zzbqjVar.zzb);
            }
            String[] strArr3 = zzbqjVar.zze;
            String[] strArr4 = zzbqjVar.zzf;
            if (strArr3.length != strArr4.length) {
                return null;
            }
            HashMap map = new HashMap();
            for (int i2 = 0; i2 < strArr3.length; i2++) {
                map.put(strArr3[i2], strArr4[i2]);
            }
            return new zzask(zzbqjVar.zzc, zzbqjVar.zzd, map, zzbqjVar.zzg, zzbqjVar.zzh);
        } catch (InterruptedException | ExecutionException unused) {
            long jElapsedRealtime3 = com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime() - jElapsedRealtime;
            StringBuilder sb2 = new StringBuilder(String.valueOf(jElapsedRealtime3).length() + 32);
            sb2.append("Http assets remote cache took ");
            sb2.append(jElapsedRealtime3);
            sb2.append(TranslateLanguage.MALAY);
            com.google.android.gms.ads.internal.util.zze.zza(sb2.toString());
            return null;
        } catch (Throwable th) {
            long jElapsedRealtime4 = com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime() - jElapsedRealtime;
            StringBuilder sb3 = new StringBuilder(String.valueOf(jElapsedRealtime4).length() + 32);
            sb3.append("Http assets remote cache took ");
            sb3.append(jElapsedRealtime4);
            sb3.append(TranslateLanguage.MALAY);
            com.google.android.gms.ads.internal.util.zze.zza(sb3.toString());
            throw th;
        }
    }

    final /* synthetic */ void zzb() {
        if (this.zza == null) {
            return;
        }
        this.zza.disconnect();
        Binder.flushPendingCommands();
    }

    final /* synthetic */ zzbqg zzc() {
        return this.zza;
    }
}
