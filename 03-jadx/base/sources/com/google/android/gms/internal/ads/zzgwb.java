package com.google.android.gms.internal.ads;

import java.util.Iterator;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgwb extends zzgtk {
    final /* synthetic */ Iterator zza;
    final /* synthetic */ zzgsk zzb;

    zzgwb(Iterator it, zzgsk zzgskVar) {
        this.zza = it;
        this.zzb = zzgskVar;
    }

    @Override // com.google.android.gms.internal.ads.zzgtk
    protected final Object zza() {
        zzgsk zzgskVar;
        Object next;
        do {
            Iterator it = this.zza;
            if (!it.hasNext()) {
                zzb();
                return null;
            }
            zzgskVar = this.zzb;
            next = it.next();
        } while (!zzgskVar.zza(next));
        return next;
    }
}
