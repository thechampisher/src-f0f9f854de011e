package com.google.android.gms.internal.ads;

import android.text.TextUtils;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbhw {
    static List zza() {
        ArrayList arrayList = new ArrayList();
        zzc(arrayList, zzbjf.zzd("gad:dynamite_module:experiment_id", ""));
        zzc(arrayList, zzbjs.zza);
        zzc(arrayList, zzbjs.zzb);
        zzc(arrayList, zzbjs.zzc);
        zzc(arrayList, zzbjs.zzd);
        zzc(arrayList, zzbjs.zze);
        zzc(arrayList, zzbjs.zzu);
        zzc(arrayList, zzbjs.zzf);
        zzc(arrayList, zzbjs.zzm);
        zzc(arrayList, zzbjs.zzn);
        zzc(arrayList, zzbjs.zzo);
        zzc(arrayList, zzbjs.zzp);
        zzc(arrayList, zzbjs.zzq);
        zzc(arrayList, zzbjs.zzr);
        zzc(arrayList, zzbjs.zzs);
        zzc(arrayList, zzbjs.zzt);
        zzc(arrayList, zzbjs.zzg);
        zzc(arrayList, zzbjs.zzh);
        zzc(arrayList, zzbjs.zzi);
        zzc(arrayList, zzbjs.zzj);
        zzc(arrayList, zzbjs.zzk);
        zzc(arrayList, zzbjs.zzl);
        return arrayList;
    }

    static List zzb() {
        ArrayList arrayList = new ArrayList();
        zzc(arrayList, zzbkh.zza);
        return arrayList;
    }

    private static void zzc(List list, zzbjf zzbjfVar) {
        String str = (String) zzbjfVar.zze();
        if (TextUtils.isEmpty(str)) {
            return;
        }
        list.add(str);
    }
}
