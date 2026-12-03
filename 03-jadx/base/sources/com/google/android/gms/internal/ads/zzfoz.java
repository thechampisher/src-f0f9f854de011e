package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public interface zzfoz {
    static zzfoz zzn(Context context, int i) {
        boolean zBooleanValue;
        if (zzfpm.zza()) {
            int i2 = i - 2;
            if (i2 == 20 || i2 == 21) {
                zBooleanValue = ((Boolean) zzbjo.zze.zze()).booleanValue();
            } else if (i2 != 110) {
                switch (i2) {
                    case 2:
                    case 3:
                    case 6:
                    case 7:
                    case 8:
                        zBooleanValue = ((Boolean) zzbjo.zzc.zze()).booleanValue();
                        break;
                    case 4:
                    case 9:
                    case 10:
                    case 11:
                    case 12:
                    case 13:
                        zBooleanValue = ((Boolean) zzbjo.zzd.zze()).booleanValue();
                        break;
                    case 5:
                        zBooleanValue = ((Boolean) zzbjo.zzb.zze()).booleanValue();
                        break;
                }
            } else {
                zBooleanValue = ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzki)).booleanValue();
            }
            if (zBooleanValue) {
                return new zzfpb(context, i);
            }
        }
        return new zzfqc();
    }

    static zzfoz zzo(Context context, int i, int i2, com.google.android.gms.ads.internal.client.zzm zzmVar) {
        zzfoz zzfozVarZzn = zzn(context, i);
        if (zzfozVarZzn instanceof zzfpb) {
            zzfozVarZzn.zza();
            zzfozVarZzn.zzp(i2);
            zzfozVarZzn.zzf(com.google.android.gms.ads.nonagon.signalgeneration.zzv.zzd(zzmVar.zzm));
            String str = zzmVar.zzp;
            if (zzfpi.zza(str)) {
                zzfozVarZzn.zze(str);
            }
        }
        return zzfozVarZzn;
    }

    zzfoz zza();

    boolean zzb();

    zzfoz zzc();

    zzfoz zzd(boolean z);

    zzfoz zze(String str);

    zzfoz zzf(zzfpo zzfpoVar);

    zzfoz zzg(zzfju zzfjuVar);

    zzfoz zzh(com.google.android.gms.ads.internal.client.zze zzeVar);

    zzfoz zzi(String str);

    zzfoz zzj(Throwable th);

    zzfoz zzk(String str);

    boolean zzl();

    zzfpc zzm();

    zzfoz zzp(int i);
}
