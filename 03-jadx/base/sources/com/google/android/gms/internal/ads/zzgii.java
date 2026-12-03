package com.google.android.gms.internal.ads;

import android.content.Context;
import android.content.pm.PackageManager;
import java.io.UnsupportedEncodingException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgii {
    private final Context zza;
    private final zzgph zzb;
    private final zzgge zzc;
    private final String zzd;

    zzgii(Context context, zzgph zzgphVar, zzgge zzggeVar, zzgcf zzgcfVar) {
        this.zza = context;
        this.zzb = zzgphVar;
        this.zzc = zzggeVar;
        this.zzd = zzgcfVar.zzd();
    }

    public final String zza(boolean z, long j) {
        String string;
        zzgpf zzgpfVarZza = this.zzb.zza(55);
        try {
            try {
                zzgpfVarZza.zza();
                zzayh zzayhVarZza = zzayi.zza();
                zzayhVarZza.zzb(this.zzd);
                zzayhVarZza.zza("0.856415045");
                Context context = this.zza;
                zzayhVarZza.zzd(context.getPackageName());
                zzayhVarZza.zzc(System.currentTimeMillis() / 1000);
                zzayhVarZza.zzf((System.currentTimeMillis() - j) / 1000);
                try {
                    zzayhVarZza.zze(context.getPackageManager().getPackageInfo(context.getPackageName(), 0).versionCode);
                } catch (PackageManager.NameNotFoundException unused) {
                    zzayhVarZza.zze(-1L);
                }
                zzgge zzggeVar = this.zzc;
                if (!zzggeVar.zzc()) {
                    zzggeVar.zza();
                }
                zzayo zzayoVarZzf = zzggeVar.zzf(((zzayi) zzayhVarZza.zzbu()).zzaN(), null);
                zzayoVarZzf.zzc(5);
                zzayoVarZzf.zzd(2);
                string = zzgda.zza(((zzayp) zzayoVarZzf.zzbu()).zzaN(), true);
            } catch (Throwable th) {
                zzgpfVarZza.zzc();
                throw th;
            }
        } catch (UnsupportedEncodingException e) {
            zzgpfVarZza.zzb(e);
            string = Integer.toString(7);
        } catch (Throwable th2) {
            zzgpfVarZza.zzb(th2);
            throw th2;
        }
        zzgpfVarZza.zzc();
        return string;
    }
}
