package com.google.android.gms.internal.ads;

import java.util.AbstractMap;
import java.util.HashSet;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbtb implements zzbrs, zzbta {
    private final zzbta zza;
    private final HashSet zzb = new HashSet();

    public zzbtb(zzbta zzbtaVar) {
        this.zza = zzbtaVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbrs, com.google.android.gms.internal.ads.zzbsd
    public final void zza(String str) {
        this.zza.zza(str);
    }

    public final void zzf() {
        HashSet<AbstractMap.SimpleEntry> hashSet = this.zzb;
        for (AbstractMap.SimpleEntry simpleEntry : hashSet) {
            String string = ((zzbov) simpleEntry.getValue()).toString();
            String.valueOf(string);
            com.google.android.gms.ads.internal.util.zze.zza("Unregistering eventhandler: ".concat(String.valueOf(string)));
            this.zza.zzn((String) simpleEntry.getKey(), (zzbov) simpleEntry.getValue());
        }
        hashSet.clear();
    }

    @Override // com.google.android.gms.internal.ads.zzbta
    public final void zzm(String str, zzbov zzbovVar) {
        this.zza.zzm(str, zzbovVar);
        this.zzb.add(new AbstractMap.SimpleEntry(str, zzbovVar));
    }

    @Override // com.google.android.gms.internal.ads.zzbta
    public final void zzn(String str, zzbov zzbovVar) {
        this.zza.zzn(str, zzbovVar);
        this.zzb.remove(new AbstractMap.SimpleEntry(str, zzbovVar));
    }
}
