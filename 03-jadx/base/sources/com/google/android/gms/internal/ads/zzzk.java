package com.google.android.gms.internal.ads;

import java.util.Collections;
import java.util.Comparator;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final /* synthetic */ class zzzk implements Comparator {
    static final /* synthetic */ zzzk zza = new zzzk();

    private /* synthetic */ zzzk() {
    }

    @Override // java.util.Comparator
    public final /* synthetic */ int compare(Object obj, Object obj2) {
        List list = (List) obj2;
        List list2 = (List) obj;
        return zzguz.zzg().zza((zzaai) Collections.max(list2, zzaah.zza), (zzaai) Collections.max(list, zzaac.zza), zzaad.zza).zzb(list2.size(), list.size()).zza((zzaai) Collections.max(list2, zzaae.zza), (zzaai) Collections.max(list, zzaaf.zza), zzaag.zza).zze();
    }
}
