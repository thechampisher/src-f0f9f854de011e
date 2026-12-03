package com.google.android.gms.internal.ads;

import android.content.Context;
import java.util.HashMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfmg {
    private final HashMap zza = new HashMap();

    public final zzfmf zza(zzflw zzflwVar, Context context, zzflo zzfloVar, zzfml zzfmlVar) {
        HashMap map = this.zza;
        zzfmf zzfmfVar = (zzfmf) map.get(zzflwVar);
        if (zzfmfVar != null) {
            return zzfmfVar;
        }
        zzflt zzfltVar = new zzflt(zzflz.zza(zzflwVar, context));
        zzfmf zzfmfVar2 = new zzfmf(zzfltVar, new zzfmo(zzfltVar, zzfloVar, zzfmlVar));
        map.put(zzflwVar, zzfmfVar2);
        return zzfmfVar2;
    }
}
