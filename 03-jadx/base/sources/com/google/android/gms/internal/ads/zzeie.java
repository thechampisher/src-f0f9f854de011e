package com.google.android.gms.internal.ads;

import java.util.Objects;
import java.util.concurrent.Callable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeie {
    private final zzeia zza;
    private final zzhbf zzb;

    public zzeie(zzeia zzeiaVar, zzhbf zzhbfVar) {
        this.zza = zzeiaVar;
        this.zzb = zzhbfVar;
    }

    public final void zza(zzfnp zzfnpVar) {
        final zzeia zzeiaVar = this.zza;
        Objects.requireNonNull(zzeiaVar);
        Callable callable = new Callable() { // from class: com.google.android.gms.internal.ads.zzeid
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return zzeiaVar.getWritableDatabase();
            }
        };
        zzhbf zzhbfVar = this.zzb;
        zzhav.zzr(zzhbfVar.submit(callable), new zzeic(this, zzfnpVar), zzhbfVar);
    }
}
