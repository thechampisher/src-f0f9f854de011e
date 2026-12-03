package com.google.android.gms.ads.internal.util;

import android.content.Context;
import com.google.android.gms.internal.ads.zzask;
import com.google.android.gms.internal.ads.zzaso;
import com.google.android.gms.internal.ads.zzasr;
import com.google.android.gms.internal.ads.zzasx;
import com.google.android.gms.internal.ads.zzatc;
import com.google.android.gms.internal.ads.zzatd;
import com.google.android.gms.internal.ads.zzatk;
import com.google.android.gms.internal.ads.zzatp;
import com.google.android.gms.internal.ads.zzbhv;
import com.google.android.gms.internal.ads.zzbqt;
import com.google.android.gms.internal.ads.zzfyl;
import java.io.File;
import java.util.regex.Pattern;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzay extends zzatd {
    private final Context zzb;

    private zzay(Context context, zzatc zzatcVar) {
        super(zzatcVar);
        this.zzb = context;
    }

    public static zzasr zzb(Context context) {
        zzasr zzasrVar = new zzasr(new zzatk(new File(zzfyl.zza().zza(context.getCacheDir(), "admob_volley")), 20971520), new zzay(context, new zzatp(null, null)), 4);
        zzasrVar.zza();
        return zzasrVar;
    }

    @Override // com.google.android.gms.internal.ads.zzatd, com.google.android.gms.internal.ads.zzash
    public final zzask zza(zzaso zzasoVar) throws zzasx {
        if (zzasoVar.zza() == 0) {
            if (Pattern.matches((String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzfr), zzasoVar.zzh())) {
                Context context = this.zzb;
                com.google.android.gms.ads.internal.client.zzay.zza();
                if (com.google.android.gms.ads.internal.util.client.zzf.zzz(context, 13400000)) {
                    zzask zzaskVarZza = new zzbqt(context).zza(zzasoVar);
                    if (zzaskVarZza != null) {
                        String strZzh = zzasoVar.zzh();
                        String.valueOf(strZzh);
                        zze.zza("Got gmscore asset response: ".concat(String.valueOf(strZzh)));
                        return zzaskVarZza;
                    }
                    String strZzh2 = zzasoVar.zzh();
                    String.valueOf(strZzh2);
                    zze.zza("Failed to get gmscore asset response: ".concat(String.valueOf(strZzh2)));
                }
            }
        }
        return super.zza(zzasoVar);
    }
}
