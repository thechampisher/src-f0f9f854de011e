package com.google.android.gms.internal.ads;

import java.util.Collections;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
abstract class zzhag extends zzgzx {
    private List zza;

    zzhag(zzgvi zzgviVar, boolean z) {
        super(zzgviVar, z, true);
        List listZzb = zzgviVar.isEmpty() ? Collections.EMPTY_LIST : zzgwm.zzb(zzgviVar.size());
        for (int i = 0; i < zzgviVar.size(); i++) {
            listZzb.add(null);
        }
        this.zza = listZzb;
    }

    @Override // com.google.android.gms.internal.ads.zzgzx
    final void zzA(int i) {
        super.zzA(i);
        this.zza = null;
    }

    abstract Object zzD(List list);

    @Override // com.google.android.gms.internal.ads.zzgzx
    final void zzw(int i, Object obj) {
        List list = this.zza;
        if (list != null) {
            list.set(i, new zzhaf(obj));
        }
    }

    @Override // com.google.android.gms.internal.ads.zzgzx
    final void zzx() {
        List list = this.zza;
        if (list != null) {
            zza(zzD(list));
        }
    }
}
