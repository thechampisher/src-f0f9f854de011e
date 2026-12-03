package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import java.util.Locale;
import javax.annotation.ParametersAreNonnullByDefault;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
@ParametersAreNonnullByDefault
public final class zzbte {
    private final Object zza = new Object();
    private final Object zzb = new Object();
    private zzbtn zzc;
    private zzbtn zzd;

    private static final Context zzd(Context context) {
        Context applicationContext = context.getApplicationContext();
        return applicationContext == null ? context : applicationContext;
    }

    private static final boolean zze(Context context) {
        if (((Boolean) zzbkb.zzc.zze()).booleanValue()) {
            return false;
        }
        return com.google.android.gms.ads.internal.util.zzs.zzk(zzd(context)).zza().toLowerCase(Locale.ROOT).equals("ru");
    }

    public final zzbtn zza(Context context, VersionInfoParcel versionInfoParcel, zzfpm zzfpmVar) {
        zzbtn zzbtnVar;
        String str;
        synchronized (this.zzb) {
            if (this.zzd == null) {
                Context contextZzd = zzd(context);
                if (zze(context)) {
                    str = (String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzc);
                } else {
                    str = (String) zzbkf.zza.zze();
                }
                this.zzd = new zzbtn(contextZzd, versionInfoParcel, str, zzfpmVar);
            }
            zzbtnVar = this.zzd;
        }
        return zzbtnVar;
    }

    public final zzbtn zzb(Context context, VersionInfoParcel versionInfoParcel, zzfpm zzfpmVar) {
        zzbtn zzbtnVar;
        String str;
        synchronized (this.zza) {
            if (this.zzc == null) {
                if (zze(context)) {
                    str = (String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzc);
                } else if (((Boolean) zzbkb.zzg.zze()).booleanValue()) {
                    str = (String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zza);
                } else {
                    str = (String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzb);
                }
                this.zzc = new zzbtn(zzd(context), versionInfoParcel, str, zzfpmVar);
            }
            zzbtnVar = this.zzc;
        }
        return zzbtnVar;
    }

    public final void zzc() {
        synchronized (this.zza) {
            zzbtn zzbtnVar = this.zzc;
            if (zzbtnVar != null) {
                zzbtnVar.zzc();
                this.zzc = null;
            }
        }
    }
}
