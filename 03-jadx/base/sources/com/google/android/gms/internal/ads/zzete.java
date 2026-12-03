package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.Bundle;
import android.os.RemoteException;
import android.util.Pair;
import java.util.concurrent.ScheduledExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzete implements zzesx {
    private final zzfkc zza;
    private final zzcmo zzb;
    private final Context zzc;
    private final zzesu zzd;
    private final zzfpm zze;
    private zzcxn zzf;

    public zzete(zzcmo zzcmoVar, Context context, zzesu zzesuVar, zzfkc zzfkcVar) {
        this.zzb = zzcmoVar;
        this.zzc = context;
        this.zzd = zzesuVar;
        this.zza = zzfkcVar;
        this.zze = zzcmoVar.zzx();
        zzfkcVar.zzt(zzesuVar.zzc());
    }

    @Override // com.google.android.gms.internal.ads.zzesx
    public final boolean zza(com.google.android.gms.ads.internal.client.zzm zzmVar, String str, zzesv zzesvVar, zzesw zzeswVar) throws RemoteException {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdi)).booleanValue()) {
            com.google.android.gms.ads.internal.client.zzay.zzc();
        }
        com.google.android.gms.ads.internal.zzt.zzc();
        Context context = this.zzc;
        if (com.google.android.gms.ads.internal.util.zzs.zzK(context) && zzmVar.zzs == null) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzf("Failed to load the ad because app ID is missing.");
            this.zzb.zzb().execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzetd
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzc();
                }
            });
            return false;
        }
        if (str == null) {
            int i2 = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzf("Ad unit ID should not be null for NativeAdLoader.");
            this.zzb.zzb().execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzetc
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzd();
                }
            });
            return false;
        }
        boolean z = zzmVar.zzf;
        zzfla.zzb(context, z);
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkm)).booleanValue() && z) {
            this.zzb.zzw().zzc(true);
        }
        int i3 = ((zzesy) zzesvVar).zza;
        long jCurrentTimeMillis = com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis();
        String strZza = zzdxz.PUBLIC_API_CALL.zza();
        Long lValueOf = Long.valueOf(jCurrentTimeMillis);
        Bundle bundleZza = zzdyb.zza(new Pair(strZza, lValueOf), new Pair(zzdxz.DYNAMITE_ENTER.zza(), lValueOf));
        zzfkc zzfkcVar = this.zza;
        zzfkcVar.zza(zzmVar);
        zzfkcVar.zzv(bundleZza);
        zzfkcVar.zzl(i3);
        zzfkd zzfkdVarZzA = zzfkcVar.zzA();
        zzfoz zzfozVarZzo = zzfoz.zzo(context, zzfpi.zzg(zzfkdVarZzA), 8, zzmVar);
        com.google.android.gms.ads.internal.client.zzcl zzclVar = zzfkdVarZzA.zzo;
        if (zzclVar != null) {
            this.zzd.zzc().zzo(zzclVar);
        }
        zzcmo zzcmoVar = this.zzb;
        zzdng zzdngVarZzo = zzcmoVar.zzo();
        zzdbf zzdbfVar = new zzdbf();
        zzdbfVar.zza(context);
        zzdbfVar.zzb(zzfkdVarZzA);
        zzdngVarZzo.zzf(zzdbfVar.zze());
        zzdhv zzdhvVar = new zzdhv();
        zzesu zzesuVar = this.zzd;
        zzdhvVar.zze(zzesuVar.zzc(), zzcmoVar.zzb());
        zzdngVarZzo.zzg(zzdhvVar.zzn());
        zzdngVarZzo.zze(zzesuVar.zzb());
        zzfpj zzfpjVarZzc = null;
        zzdngVarZzo.zzd(new zzcun(null));
        zzdnh zzdnhVarZzh = zzdngVarZzo.zzh();
        if (((Boolean) zzbjo.zzc.zze()).booleanValue()) {
            zzfpjVarZzc = zzdnhVarZzh.zzc();
            zzfpjVarZzc.zzi(8);
            zzfpjVarZzc.zzc(zzmVar.zzp);
            zzfpjVarZzc.zzd(zzmVar.zzm);
        }
        zzfpj zzfpjVar = zzfpjVarZzc;
        zzcmoVar.zzv().zza(1);
        zzhbf zzhbfVarZzc = zzfnf.zzc();
        ScheduledExecutorService scheduledExecutorServiceZzc = zzcmoVar.zzc();
        zzcyc zzcycVarZza = zzdnhVarZzh.zza();
        zzcxn zzcxnVar = new zzcxn(zzhbfVarZzc, scheduledExecutorServiceZzc, zzcycVarZza.zzc(zzcycVarZza.zzb()));
        this.zzf = zzcxnVar;
        zzcxnVar.zza(new zzetb(this, zzeswVar, zzfpjVar, zzfozVarZzo, zzdnhVarZzh));
        return true;
    }

    @Override // com.google.android.gms.internal.ads.zzesx
    public final boolean zzb() {
        zzcxn zzcxnVar = this.zzf;
        return zzcxnVar != null && zzcxnVar.zzb();
    }

    final /* synthetic */ void zzc() {
        this.zzd.zze().zzdJ(zzflf.zzd(4, null, null));
    }

    final /* synthetic */ void zzd() {
        this.zzd.zze().zzdJ(zzflf.zzd(6, null, null));
    }

    final /* synthetic */ zzcmo zze() {
        return this.zzb;
    }

    final /* synthetic */ zzesu zzf() {
        return this.zzd;
    }

    final /* synthetic */ zzfpm zzg() {
        return this.zze;
    }
}
