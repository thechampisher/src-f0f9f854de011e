package com.google.android.gms.internal.ads;

import android.content.Context;
import android.content.SharedPreferences;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzcdf {
    static zzcdf zzi;

    public static synchronized zzcdf zzb(Context context) {
        zzcdf zzcdfVar = zzi;
        if (zzcdfVar != null) {
            return zzcdfVar;
        }
        Context applicationContext = context.getApplicationContext();
        zzbhv.zza(applicationContext);
        com.google.android.gms.ads.internal.util.zzg zzgVarZzo = com.google.android.gms.ads.internal.zzt.zzh().zzo();
        zzgVarZzo.zza(applicationContext);
        zzccz zzcczVar = new zzccz(null);
        zzcczVar.zza(applicationContext);
        zzcczVar.zzb(com.google.android.gms.ads.internal.zzt.zzk());
        zzcczVar.zzc(zzgVarZzo);
        zzcczVar.zzd(com.google.android.gms.ads.internal.zzt.zzD());
        zzcdf zzcdfVarZze = zzcczVar.zze();
        zzi = zzcdfVarZze;
        ((zzcct) ((zzcda) zzcdfVarZze).zzc.zzb()).zza();
        final zzcdk zzcdkVar = (zzcdk) ((zzcda) zzi).zzh.zzb();
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzbg)).booleanValue()) {
            com.google.android.gms.ads.internal.zzt.zzc();
            final Map mapZzx = com.google.android.gms.ads.internal.util.zzs.zzx((String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzbh));
            Iterator it = mapZzx.keySet().iterator();
            while (it.hasNext()) {
                zzcdkVar.zzb((String) it.next());
            }
            zzcdkVar.zza(new zzcdi() { // from class: com.google.android.gms.internal.ads.zzcdj
                @Override // com.google.android.gms.internal.ads.zzcdi
                public final /* synthetic */ void zza(SharedPreferences sharedPreferences, String str, String str2) {
                    zzcdkVar.zzc(mapZzx, sharedPreferences, str, str2);
                }
            });
        }
        return zzi;
    }

    abstract zzccx zza();
}
