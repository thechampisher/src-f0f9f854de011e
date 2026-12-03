package com.google.android.gms.internal.ads;

import java.util.ArrayList;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzalw implements zzagn {
    public final int zza;
    public final zzgze zzb;

    public zzalw(int i, int[] iArr) {
        this.zza = i;
        this.zzb = iArr != null ? zzgze.zzb(iArr) : zzgze.zza();
    }

    public final String toString() {
        zzgze zzgzeVar = this.zzb;
        ArrayList arrayList = new ArrayList(zzgzeVar.zzc());
        for (int i = 0; i < zzgzeVar.zzc(); i++) {
            arrayList.add(zzfk.zzx(zzgzeVar.zzd(i)));
        }
        String strZzx = zzfk.zzx(this.zza);
        String string = arrayList.toString();
        StringBuilder sb = new StringBuilder(strZzx.length() + 37 + string.length() + 1);
        sb.append("UnsupportedBrands{major=");
        sb.append(strZzx);
        sb.append(", compatible=");
        sb.append(string);
        sb.append("}");
        return sb.toString();
    }
}
