package com.google.android.gms.internal.ads;

import java.util.Map;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgur extends zzgud {
    final /* synthetic */ zzgut zza;
    private final Object zzb;
    private int zzc;

    zzgur(zzgut zzgutVar, int i) {
        Objects.requireNonNull(zzgutVar);
        this.zza = zzgutVar;
        this.zzb = zzgutVar.zzo(i);
        this.zzc = i;
    }

    private final void zza() {
        int i = this.zzc;
        if (i != -1) {
            zzgut zzgutVar = this.zza;
            if (i < zzgutVar.size() && Objects.equals(this.zzb, zzgutVar.zzo(this.zzc))) {
                return;
            }
        }
        this.zzc = this.zza.zzi(this.zzb);
    }

    @Override // com.google.android.gms.internal.ads.zzgud, java.util.Map.Entry
    public final Object getKey() {
        return this.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzgud, java.util.Map.Entry
    public final Object getValue() {
        zzgut zzgutVar = this.zza;
        Map mapZzc = zzgutVar.zzc();
        if (mapZzc != null) {
            return mapZzc.get(this.zzb);
        }
        zza();
        int i = this.zzc;
        if (i == -1) {
            return null;
        }
        return zzgutVar.zzp(i);
    }

    @Override // com.google.android.gms.internal.ads.zzgud, java.util.Map.Entry
    public final Object setValue(Object obj) {
        zzgut zzgutVar = this.zza;
        Map mapZzc = zzgutVar.zzc();
        if (mapZzc != null) {
            return mapZzc.put(this.zzb, obj);
        }
        zza();
        int i = this.zzc;
        if (i == -1) {
            zzgutVar.put(this.zzb, obj);
            return null;
        }
        Object objZzp = zzgutVar.zzp(i);
        zzgutVar.zzq(this.zzc, obj);
        return objZzp;
    }
}
