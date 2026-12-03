package com.google.android.gms.ads.internal;

import android.content.Context;
import android.net.Uri;
import android.text.TextUtils;
import com.google.android.gms.internal.ads.zzbzp;
import com.google.android.gms.internal.ads.zzccs;
import java.util.Collections;
import java.util.List;
import javax.annotation.ParametersAreNonnullByDefault;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
@ParametersAreNonnullByDefault
public final class zzb {
    private final Context zza;
    private boolean zzb;
    private final zzccs zzc;
    private final zzbzp zzd = new zzbzp(false, Collections.EMPTY_LIST);

    public zzb(Context context, zzccs zzccsVar, zzbzp zzbzpVar) {
        this.zza = context;
        this.zzc = zzccsVar;
    }

    private final boolean zzd() {
        zzccs zzccsVar = this.zzc;
        return (zzccsVar != null && zzccsVar.zza().zzf) || this.zzd.zza;
    }

    public final void zza() {
        this.zzb = true;
    }

    public final boolean zzb() {
        return !zzd() || this.zzb;
    }

    public final void zzc(String str) {
        List<String> list;
        if (zzd()) {
            if (str == null) {
                str = "";
            }
            zzccs zzccsVar = this.zzc;
            if (zzccsVar != null) {
                zzccsVar.zze(str, null, 3);
                return;
            }
            zzbzp zzbzpVar = this.zzd;
            if (!zzbzpVar.zza || (list = zzbzpVar.zzb) == null) {
                return;
            }
            for (String str2 : list) {
                if (!TextUtils.isEmpty(str2)) {
                    String strReplace = str2.replace("{NAVIGATION_URL}", Uri.encode(str));
                    Context context = this.zza;
                    zzt.zzc();
                    com.google.android.gms.ads.internal.util.zzs.zzO(context, "", strReplace);
                }
            }
        }
    }
}
