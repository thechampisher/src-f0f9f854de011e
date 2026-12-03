package com.google.android.gms.internal.ads;

import java.util.Comparator;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbfg implements Comparator {
    public zzbfg(zzbfh zzbfhVar) {
        Objects.requireNonNull(zzbfhVar);
    }

    @Override // java.util.Comparator
    public final /* bridge */ /* synthetic */ int compare(Object obj, Object obj2) {
        zzbew zzbewVar = (zzbew) obj;
        zzbew zzbewVar2 = (zzbew) obj2;
        if (zzbewVar.zzb() < zzbewVar2.zzb()) {
            return -1;
        }
        if (zzbewVar.zzb() > zzbewVar2.zzb()) {
            return 1;
        }
        if (zzbewVar.zza() < zzbewVar2.zza()) {
            return -1;
        }
        if (zzbewVar.zza() > zzbewVar2.zza()) {
            return 1;
        }
        float fZzd = (zzbewVar.zzd() - zzbewVar.zzb()) * (zzbewVar.zzc() - zzbewVar.zza());
        float fZzd2 = (zzbewVar2.zzd() - zzbewVar2.zzb()) * (zzbewVar2.zzc() - zzbewVar2.zza());
        if (fZzd > fZzd2) {
            return -1;
        }
        return fZzd < fZzd2 ? 1 : 0;
    }
}
