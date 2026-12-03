package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.android.gms.ads.nonagon.devicetier.DeviceTierManager;
import com.google.android.gms.dynamite.descriptors.com.google.android.gms.ads.dynamite.ModuleDescriptor;
import java.util.Arrays;
import java.util.concurrent.Executor;
import java.util.concurrent.ScheduledExecutorService;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzcmo implements zzcqv {

    @Nullable
    private static zzcmo zza;

    private static synchronized zzcmo zzH(Context context, @Nullable zzbuh zzbuhVar, int i, boolean z, int i2, zzcny zzcnyVar) {
        zzcmo zzcmoVar = zza;
        if (zzcmoVar != null) {
            return zzcmoVar;
        }
        long jCurrentTimeMillis = com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis();
        zzbhv.zza(context);
        if (((Boolean) zzbjn.zze.zze()).booleanValue()) {
            zzbhg.zza(context);
        }
        zzfkz zzfkzVarZza = zzfkz.zza(context);
        VersionInfoParcel versionInfoParcelZzb = zzfkzVarZza.zzb(ModuleDescriptor.MODULE_VERSION, false, i2);
        zzfkzVarZza.zzc(zzbuhVar);
        zzcon zzconVar = new zzcon(null);
        zzcmp zzcmpVar = new zzcmp();
        zzcmpVar.zza(versionInfoParcelZzb);
        zzcmpVar.zzb(context);
        zzcmpVar.zzc(jCurrentTimeMillis);
        zzconVar.zza(new zzcmq(zzcmpVar, null));
        zzconVar.zzb(new zzcpk(zzcnyVar));
        zzcmo zzcmoVarZzc = zzconVar.zzc();
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzpj)).booleanValue()) {
            com.google.android.gms.ads.internal.zzt.zze().zza(zzfnf.zzc(), zzcmoVarZzc.zzD(), context);
            com.google.android.gms.ads.internal.zzt.zze().zzb();
        }
        ((zzedg) ((zzcoc) zzcmoVarZzc).zzs.zzb()).zza();
        ((zzcmh) ((zzcoc) zzcmoVarZzc).zzr.zzb()).zza(context, versionInfoParcelZzb);
        com.google.android.gms.ads.internal.zzt.zzh().zze(context, versionInfoParcelZzb, zzcmoVarZzc.zzD());
        com.google.android.gms.ads.internal.zzt.zzj().zza(context);
        com.google.android.gms.ads.internal.zzt.zzc().zzc(context);
        com.google.android.gms.ads.internal.zzt.zzc().zzd(context);
        com.google.android.gms.ads.internal.util.zzd.zza(context);
        com.google.android.gms.ads.internal.zzt.zzg().zza(context);
        com.google.android.gms.ads.internal.zzt.zzA().zza(context);
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzpF)).booleanValue()) {
            String str = (String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzpG);
            if (!str.isEmpty()) {
                if (Arrays.asList(str.split(",")).contains(context.getPackageName())) {
                    zzcmoVarZzc.zzE().zza(com.google.android.gms.ads.internal.zzt.zzg());
                }
            }
        } else {
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzpE)).booleanValue()) {
                zzcmoVarZzc.zzE().zza(com.google.android.gms.ads.internal.zzt.zzg());
            }
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzpP)).booleanValue()) {
            ((DeviceTierManager) ((zzcoc) zzcmoVarZzc).zzm.zzb()).initialize();
        }
        ((com.google.android.gms.ads.internal.util.zzbz) ((zzcoc) zzcmoVarZzc).zzay.zzb()).zza();
        zzcdf.zzb(context);
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhh)).booleanValue()) {
            if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzbj)).booleanValue()) {
                new zzeiz(context, versionInfoParcelZzb, new zzbgu(new zzbgz(context)), new zzeie(new zzeia(context), (zzhbf) ((zzcoc) zzcmoVarZzc).zzd.zzb())).zza(com.google.android.gms.ads.internal.zzt.zzh().zzo().zzx());
            }
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzpy)).booleanValue()) {
            zzcmoVarZzc.zzg().zza();
        }
        zza = zzcmoVarZzc;
        return zzcmoVarZzc;
    }

    public static zzcmo zza(Context context, @Nullable zzbuh zzbuhVar, int i) {
        return zzH(context, zzbuhVar, ModuleDescriptor.MODULE_VERSION, false, i, new zzcny());
    }

    public abstract zzeah zzA();

    public abstract zzfkt zzB();

    public abstract zzect zzC();

    public abstract zzdyq zzD();

    abstract zzdvz zzE();

    @Override // com.google.android.gms.internal.ads.zzcqv
    public final zzcdy zzF() {
        return zzG();
    }

    public abstract zzcdy zzG();

    public abstract Executor zzb();

    public abstract ScheduledExecutorService zzc();

    public abstract zzdex zzd();

    public abstract zzcpw zze();

    public abstract zzfse zzf();

    public abstract zzegl zzg();

    public abstract zzegn zzh();

    public abstract zzcvu zzi();

    public abstract zzffz zzj();

    public abstract zzcud zzk();

    public abstract zzfel zzl();

    public abstract zzdmk zzm();

    public abstract zzfhp zzn();

    public abstract zzdng zzo();

    public abstract zzduv zzp();

    public abstract zzfjd zzq();

    public abstract com.google.android.gms.ads.nonagon.signalgeneration.zzw zzr();

    public abstract com.google.android.gms.ads.nonagon.signalgeneration.zzap zzs();

    public abstract com.google.android.gms.ads.nonagon.signalgeneration.zzq zzt();

    public abstract zzejw zzu();

    public abstract zzflc zzv();

    public abstract zzebw zzw();

    public abstract zzfpm zzx();

    @Override // com.google.android.gms.internal.ads.zzcqv
    public final zzfcr zzy(zzcai zzcaiVar, int i) {
        return zzz(new zzfdu(zzcaiVar, i));
    }

    protected abstract zzfcr zzz(zzfdu zzfduVar);
}
