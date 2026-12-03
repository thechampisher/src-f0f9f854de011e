package com.google.android.gms.internal.ads;

import java.util.List;
import java.util.Map;
import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzhs extends zzgvc {
    private final Map zza;

    public zzhs(Map map) {
        this.zza = map;
    }

    @Override // com.google.android.gms.internal.ads.zzgvc, java.util.Map
    public final boolean containsKey(Object obj) {
        return obj != null && super.containsKey(obj);
    }

    @Override // com.google.android.gms.internal.ads.zzgvc, java.util.Map
    public final boolean containsValue(Object obj) {
        return super.zzc(obj);
    }

    @Override // com.google.android.gms.internal.ads.zzgvc, java.util.Map
    public final Set entrySet() {
        return zzgxw.zzb(this.zza.entrySet(), zzhq.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzgvc, java.util.Map
    public final boolean equals(Object obj) {
        return obj != null && super.zzd(obj);
    }

    @Override // com.google.android.gms.internal.ads.zzgvc, java.util.Map
    public final /* synthetic */ Object get(Object obj) {
        if (obj == null) {
            return null;
        }
        return (List) this.zza.get(obj);
    }

    @Override // com.google.android.gms.internal.ads.zzgvc, java.util.Map
    public final int hashCode() {
        return super.zze();
    }

    @Override // com.google.android.gms.internal.ads.zzgvc, java.util.Map
    public final boolean isEmpty() {
        if (this.zza.isEmpty()) {
            return true;
        }
        return super.size() == 1 && super.containsKey(null);
    }

    @Override // com.google.android.gms.internal.ads.zzgvc, java.util.Map
    public final Set keySet() {
        return zzgxw.zzb(this.zza.keySet(), zzhr.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzgvc, java.util.Map
    public final int size() {
        return super.size() - (super.containsKey(null) ? 1 : 0);
    }

    @Override // com.google.android.gms.internal.ads.zzgvc
    protected final Map zza() {
        return this.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzgvc, com.google.android.gms.internal.ads.zzgvd
    protected final /* synthetic */ Object zzb() {
        return this.zza;
    }
}
