package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.common.util.concurrent.ListenableFuture;
import java.io.IOException;
import java.util.concurrent.Callable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfaj implements zzfbp {
    private final Context zza;
    private final zzhbf zzb;
    private final zzfkd zzc;
    private final VersionInfoParcel zzd;

    zzfaj(Context context, zzhbf zzhbfVar, zzfkd zzfkdVar, VersionInfoParcel versionInfoParcel) {
        this.zza = context;
        this.zzb = zzhbfVar;
        this.zzc = zzfkdVar;
        this.zzd = versionInfoParcel;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        return this.zzb.submit(new Callable() { // from class: com.google.android.gms.internal.ads.zzfai
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return this.zza.zzc();
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return 53;
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0041 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:12:0x0043 A[Catch: IOException -> 0x0124, TryCatch #0 {IOException -> 0x0124, blocks: (B:2:0x0000, B:4:0x0015, B:6:0x0027, B:9:0x002f, B:14:0x0055, B:15:0x0079, B:17:0x008b, B:19:0x00a1, B:21:0x00aa, B:26:0x00d0, B:28:0x00ee, B:29:0x0112, B:31:0x011d, B:24:0x00be, B:12:0x0043), top: B:36:0x0000 }] */
    /* JADX WARN: Code duplicated, block: B:14:0x0055 A[Catch: IOException -> 0x0124, TryCatch #0 {IOException -> 0x0124, blocks: (B:2:0x0000, B:4:0x0015, B:6:0x0027, B:9:0x002f, B:14:0x0055, B:15:0x0079, B:17:0x008b, B:19:0x00a1, B:21:0x00aa, B:26:0x00d0, B:28:0x00ee, B:29:0x0112, B:31:0x011d, B:24:0x00be, B:12:0x0043), top: B:36:0x0000 }] */
    /* JADX WARN: Code duplicated, block: B:23:0x00bc A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:24:0x00be A[Catch: IOException -> 0x0124, TryCatch #0 {IOException -> 0x0124, blocks: (B:2:0x0000, B:4:0x0015, B:6:0x0027, B:9:0x002f, B:14:0x0055, B:15:0x0079, B:17:0x008b, B:19:0x00a1, B:21:0x00aa, B:26:0x00d0, B:28:0x00ee, B:29:0x0112, B:31:0x011d, B:24:0x00be, B:12:0x0043), top: B:36:0x0000 }] */
    /* JADX WARN: Code duplicated, block: B:26:0x00d0 A[Catch: IOException -> 0x0124, TryCatch #0 {IOException -> 0x0124, blocks: (B:2:0x0000, B:4:0x0015, B:6:0x0027, B:9:0x002f, B:14:0x0055, B:15:0x0079, B:17:0x008b, B:19:0x00a1, B:21:0x00aa, B:26:0x00d0, B:28:0x00ee, B:29:0x0112, B:31:0x011d, B:24:0x00be, B:12:0x0043), top: B:36:0x0000 }] */
    /* JADX WARN: Code duplicated, block: B:28:0x00ee A[Catch: IOException -> 0x0124, TryCatch #0 {IOException -> 0x0124, blocks: (B:2:0x0000, B:4:0x0015, B:6:0x0027, B:9:0x002f, B:14:0x0055, B:15:0x0079, B:17:0x008b, B:19:0x00a1, B:21:0x00aa, B:26:0x00d0, B:28:0x00ee, B:29:0x0112, B:31:0x011d, B:24:0x00be, B:12:0x0043), top: B:36:0x0000 }] */
    final /* synthetic */ zzfak zzc() {
        zzgbh zzgbhVar;
        boolean z;
        boolean zZze;
        zzgbm zzgbmVarZzh;
        zzgbi zzgbiVarZza;
        try {
            Context context = this.zza;
            boolean zZza = this.zzc.zza();
            zzgbh zzgbhVar2 = new zzgbh();
            zzgbh zzgbhVar3 = new zzgbh();
            boolean zZzc = true;
            if (zZza) {
                if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzea)).booleanValue()) {
                    return new zzfak(true);
                }
            }
            if (!zZza) {
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdW)).booleanValue()) {
                    zzgbhVar2 = zzgbl.zzh(context).zzi(((Long) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzeh)).longValue(), com.google.android.gms.ads.internal.zzt.zzh().zzo().zzx());
                } else if (zZza) {
                    if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdY)).booleanValue()) {
                        zzgbhVar2 = zzgbl.zzh(context).zzi(((Long) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzeh)).longValue(), com.google.android.gms.ads.internal.zzt.zzh().zzo().zzx());
                    }
                }
            } else if (zZza) {
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdY)).booleanValue()) {
                    zzgbhVar2 = zzgbl.zzh(context).zzi(((Long) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzeh)).longValue(), com.google.android.gms.ads.internal.zzt.zzh().zzo().zzx());
                }
            }
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzee)).booleanValue()) {
                if (this.zzd.clientJarVersion < ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzed)).intValue()) {
                    zzgbm.zzh(context).zzj();
                }
            }
            if (zZza) {
                if (zZza) {
                    if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdZ)).booleanValue()) {
                        zzgbmVarZzh = zzgbm.zzh(context);
                        zzgbiVarZza = zzgbi.zza(context);
                        if (this.zzd.clientJarVersion >= ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzed)).intValue()) {
                            zzgbhVar3 = zzgbmVarZzh.zzi(((Long) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzei)).longValue(), com.google.android.gms.ads.internal.zzt.zzh().zzo().zzx());
                            zZzc = zzgbiVarZza.zzc();
                        }
                        zZze = zzgbiVarZza.zze();
                        zzgbhVar = zzgbhVar3;
                        z = zZzc;
                    }
                }
                zzgbhVar = zzgbhVar3;
                z = true;
                zZze = true;
            } else {
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdX)).booleanValue()) {
                    zzgbmVarZzh = zzgbm.zzh(context);
                    zzgbiVarZza = zzgbi.zza(context);
                    if (this.zzd.clientJarVersion >= ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzed)).intValue()) {
                        zzgbhVar3 = zzgbmVarZzh.zzi(((Long) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzei)).longValue(), com.google.android.gms.ads.internal.zzt.zzh().zzo().zzx());
                        zZzc = zzgbiVarZza.zzc();
                    }
                    zZze = zzgbiVarZza.zze();
                    zzgbhVar = zzgbhVar3;
                    z = zZzc;
                } else {
                    if (zZza) {
                        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdZ)).booleanValue()) {
                            zzgbmVarZzh = zzgbm.zzh(context);
                            zzgbiVarZza = zzgbi.zza(context);
                            if (this.zzd.clientJarVersion >= ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzed)).intValue()) {
                                zzgbhVar3 = zzgbmVarZzh.zzi(((Long) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzei)).longValue(), com.google.android.gms.ads.internal.zzt.zzh().zzo().zzx());
                                zZzc = zzgbiVarZza.zzc();
                            }
                            zZze = zzgbiVarZza.zze();
                            zzgbhVar = zzgbhVar3;
                            z = zZzc;
                        }
                    }
                    zzgbhVar = zzgbhVar3;
                    z = true;
                    zZze = true;
                }
            }
            return new zzfak(zzgbhVar2, zzgbhVar, z, zZze, zZza);
        } catch (IOException e) {
            com.google.android.gms.ads.internal.zzt.zzh().zzg(e, "PerAppIdSignal");
            return new zzfak(this.zzc.zza());
        }
    }
}
