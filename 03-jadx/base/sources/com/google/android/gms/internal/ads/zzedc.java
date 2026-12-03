package com.google.android.gms.internal.ads;

import android.text.TextUtils;
import android.util.Base64;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzedc implements zzark {
    final /* synthetic */ zzedd zza;

    zzedc(zzedd zzeddVar) {
        Objects.requireNonNull(zzeddVar);
        this.zza = zzeddVar;
    }

    @Override // com.google.android.gms.internal.ads.zzark
    public final void zza(int i) {
        zzarl zzarlVarZzd;
        try {
            zzfpw zzfpwVarZza = zzfpx.zza();
            int i2 = 3;
            if (i != 0) {
                if (i == 1) {
                    i2 = 4;
                } else if (i != 2) {
                    i2 = i != 3 ? 7 : 6;
                } else {
                    i2 = 5;
                }
            }
            zzfpwVarZza.zzh(i2);
            if (i == 0 && (zzarlVarZzd = this.zza.zzc().zzd()) != null) {
                zzfpwVarZza.zzb(zzarlVarZzd.zzb());
                zzfpwVarZza.zzc(zzarlVarZzd.zzc());
                zzfpwVarZza.zzd(zzarlVarZzd.zzd());
                zzfpwVarZza.zze(zzarlVarZzd.zze());
                zzfpwVarZza.zzf(zzarlVarZzd.zzf());
                if (!TextUtils.isEmpty(zzarlVarZzd.zza())) {
                    zzfpwVarZza.zza(zzarlVarZzd.zza());
                }
                if (!TextUtils.isEmpty(zzarlVarZzd.zzg())) {
                    zzfpwVarZza.zzg(zzarlVarZzd.zzg());
                }
            }
            zzedd zzeddVar = this.zza;
            zzeddVar.zzc().zzc();
            zzdyq zzdyqVarZzd = zzeddVar.zzd();
            String strEncodeToString = Base64.encodeToString(((zzfpx) zzfpwVarZza.zzbu()).zzaN(), 1);
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzfP)).booleanValue()) {
                zzdyp zzdypVarZza = zzdyqVarZzd.zza();
                zzdypVarZza.zzc("action", "irda");
                zzdypVarZza.zzc("irdd", strEncodeToString);
                zzdypVarZza.zzf();
            }
            zzeddVar.zze().zzQ(true);
        } catch (Exception e) {
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzfQ)).booleanValue()) {
                zzedd zzeddVar2 = this.zza;
                if (zzeddVar2.zzb == null) {
                    zzeddVar2.zzb = zzbzd.zzc(zzeddVar2.zzb());
                }
                zzeddVar2.zzb.zzh(e, "InstallReferrerUnsampled.onInstallReferrerSetupFinished");
                return;
            }
            zzedd zzeddVar3 = this.zza;
            if (zzeddVar3.zza == null) {
                zzeddVar3.zza = zzbzd.zza(zzeddVar3.zzb());
            }
            zzeddVar3.zza.zzh(e, "InstallReferrer.onInstallReferrerSetupFinished");
        }
    }
}
