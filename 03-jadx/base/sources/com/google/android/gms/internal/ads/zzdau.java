package com.google.android.gms.internal.ads;

import android.content.Context;
import java.util.ArrayList;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzdau implements zzddk, zzdcr {
    private final zzfjk zza;

    public zzdau(Context context, zzfjk zzfjkVar, zzbyl zzbylVar) {
        this.zza = zzfjkVar;
    }

    @Override // com.google.android.gms.internal.ads.zzdcr
    public final void zza(Context context) {
    }

    @Override // com.google.android.gms.internal.ads.zzdcr
    public final void zzb(Context context) {
    }

    @Override // com.google.android.gms.internal.ads.zzdcr
    public final void zzc(Context context) {
    }

    @Override // com.google.android.gms.internal.ads.zzddk
    public final void zzg() {
        zzbym zzbymVar = this.zza.zzad;
        if (zzbymVar == null || !zzbymVar.zza) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        String str = zzbymVar.zzb;
        if (str.isEmpty()) {
            return;
        }
        arrayList.add(str);
    }
}
