package com.google.android.gms.internal.ads;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzhae extends zzhag {
    zzhae(zzgvi zzgviVar, boolean z) {
        super(zzgviVar, z);
        zze();
    }

    @Override // com.google.android.gms.internal.ads.zzhag
    public final /* bridge */ /* synthetic */ Object zzD(List list) {
        ArrayList arrayListZzb = zzgwm.zzb(list.size());
        Iterator it = list.iterator();
        while (it.hasNext()) {
            zzhaf zzhafVar = (zzhaf) it.next();
            arrayListZzb.add(zzhafVar != null ? zzhafVar.zza : null);
        }
        return Collections.unmodifiableList(arrayListZzb);
    }
}
