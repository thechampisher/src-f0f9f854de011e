package com.google.android.gms.internal.ads;

import android.content.Context;
import android.content.pm.PackageManager;
import android.util.Base64;
import java.io.UnsupportedEncodingException;
import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzazn {
    public static final String zza(Context context, String str, long j, boolean z) {
        try {
            zzayh zzayhVarZza = zzayi.zza();
            zzayhVarZza.zzb(str);
            zzayhVarZza.zza("0.828153725");
            zzayhVarZza.zzd(context.getPackageName());
            zzayhVarZza.zzf((System.currentTimeMillis() - j) / 1000);
            zzayhVarZza.zzc(System.currentTimeMillis() / 1000);
            try {
                zzayhVarZza.zze(context.getPackageManager().getPackageInfo(context.getPackageName(), 0).versionCode);
            } catch (PackageManager.NameNotFoundException unused) {
                zzayhVarZza.zze(-1L);
            }
            zzayo zzayoVarZzc = zzayy.zzc(((zzayi) zzayhVarZza.zzbu()).zzaN(), null);
            zzayoVarZzc.zzc(5);
            zzayoVarZzc.zzd(2);
            return Base64.encodeToString(((zzayp) zzayoVarZzc.zzbu()).zzaN(), 11);
        } catch (UnsupportedEncodingException | GeneralSecurityException unused2) {
            return Integer.toString(7);
        }
    }
}
