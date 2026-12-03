package com.google.android.gms.internal.ads;

import java.util.Map;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbsf implements zzbov {
    final /* synthetic */ zzbru zza;
    final /* synthetic */ com.google.android.gms.ads.internal.util.zzbv zzb;
    final /* synthetic */ zzbsz zzc;

    zzbsf(zzbsz zzbszVar, zzazz zzazzVar, zzbru zzbruVar, com.google.android.gms.ads.internal.util.zzbv zzbvVar) {
        this.zza = zzbruVar;
        this.zzb = zzbvVar;
        Objects.requireNonNull(zzbszVar);
        this.zzc = zzbszVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbov
    public final /* bridge */ /* synthetic */ void zza(Object obj, Map map) {
        com.google.android.gms.ads.internal.util.zze.zza("loadJavascriptEngine > /requestReload handler: Trying to acquire lock");
        zzbsz zzbszVar = this.zzc;
        synchronized (zzbszVar.zzg()) {
            com.google.android.gms.ads.internal.util.zze.zza("loadJavascriptEngine > /requestReload handler: Lock acquired");
            com.google.android.gms.ads.internal.util.client.zzo.zzh("JS Engine is requesting an update");
            if (zzbszVar.zzk() == 0) {
                com.google.android.gms.ads.internal.util.client.zzo.zzh("Starting reload.");
                zzbszVar.zzl(2);
                zzbszVar.zza(null);
            }
            this.zza.zzn("/requestReload", (zzbov) this.zzb.zza());
        }
        com.google.android.gms.ads.internal.util.zze.zza("loadJavascriptEngine > /requestReload handler: Lock released");
    }
}
