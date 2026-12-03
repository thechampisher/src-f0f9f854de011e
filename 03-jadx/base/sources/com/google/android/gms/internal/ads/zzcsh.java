package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcsh implements zzhas {
    final /* synthetic */ zzfrf zza;
    final /* synthetic */ String zzb;
    final /* synthetic */ com.google.android.gms.ads.internal.util.client.zzv zzc;
    final /* synthetic */ zzcso zzd;

    zzcsh(zzcso zzcsoVar, zzfrf zzfrfVar, String str, com.google.android.gms.ads.internal.util.client.zzv zzvVar) {
        this.zza = zzfrfVar;
        this.zzb = str;
        this.zzc = zzvVar;
        Objects.requireNonNull(zzcsoVar);
        this.zzd = zzcsoVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(final Throwable th) {
        final zzfrf zzfrfVar = this.zza;
        final String str = this.zzb;
        final com.google.android.gms.ads.internal.util.client.zzv zzvVar = this.zzc;
        this.zzd.zzj().submit(new Runnable() { // from class: com.google.android.gms.internal.ads.zzcsg
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                boolean zBooleanValue = ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzlI)).booleanValue();
                Throwable th2 = th;
                zzcsh zzcshVar = this.zza;
                if (zBooleanValue) {
                    zzcso zzcsoVar = zzcshVar.zzd;
                    zzcsoVar.zzb = zzbzd.zzc(zzcsoVar.zzi());
                    zzcsoVar.zzb.zzh(th2, "AttributionReporting.registerSourceAndPingClickUrl");
                } else {
                    zzcso zzcsoVar2 = zzcshVar.zzd;
                    zzcsoVar2.zza = zzbzd.zza(zzcsoVar2.zzi());
                    zzcsoVar2.zza.zzh(th2, "AttributionReportingSampled.registerSourceAndPingClickUrl");
                }
                com.google.android.gms.ads.internal.util.client.zzv zzvVar2 = zzvVar;
                zzfrfVar.zzb(str, zzvVar2, null, null);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        final zzfrf zzfrfVar = this.zza;
        final String str = (String) obj;
        final com.google.android.gms.ads.internal.util.client.zzv zzvVar = this.zzc;
        this.zzd.zzj().submit(new Runnable() { // from class: com.google.android.gms.internal.ads.zzcsf
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                zzfrfVar.zzb(str, zzvVar, null, null);
            }
        });
    }
}
