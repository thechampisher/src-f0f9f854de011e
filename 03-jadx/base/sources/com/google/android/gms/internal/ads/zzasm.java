package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzasm implements Runnable {
    final /* synthetic */ String zza;
    final /* synthetic */ long zzb;
    final /* synthetic */ zzaso zzc;

    zzasm(zzaso zzasoVar, String str, long j) {
        this.zza = str;
        this.zzb = j;
        Objects.requireNonNull(zzasoVar);
        this.zzc = zzasoVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        zzaso zzasoVar = this.zzc;
        zzasoVar.zzx().zza(this.zza, this.zzb);
        zzasoVar.zzx().zzb(zzasoVar.toString());
    }
}
