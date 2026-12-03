package com.google.android.gms.internal.ads;

import java.util.Comparator;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public class zzgvz<K, V> extends zzgvu<K, V> implements zzgwu<K, V> {
    private final transient zzgvw<V> emptySet;
    private transient zzgvw zza;

    zzgvz(zzgvp zzgvpVar, int i, Comparator comparator) {
        super(zzgvpVar, i);
        this.emptySet = zzgxn.zza;
    }

    public final zzgvw zza() {
        zzgvw zzgvwVar = this.zza;
        if (zzgvwVar != null) {
            return zzgvwVar;
        }
        zzgvy zzgvyVar = new zzgvy(this);
        this.zza = zzgvyVar;
        return zzgvyVar;
    }
}
