package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.concurrent.atomic.AtomicReference;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhlv {
    private static final zzhlv zza = (zzhlv) zzhnb.zza(zzhlu.zza);
    private final AtomicReference zzb = new AtomicReference(new zzhmz(new zzhmw(), null));

    public static zzhlv zza() {
        return zza;
    }

    public final synchronized void zzb(zzhkx zzhkxVar) throws GeneralSecurityException {
        AtomicReference atomicReference = this.zzb;
        zzhmw zzhmwVar = new zzhmw((zzhmz) atomicReference.get());
        zzhmwVar.zza(zzhkxVar);
        atomicReference.set(new zzhmz(zzhmwVar, null));
    }

    public final synchronized void zzc(zzhku zzhkuVar) throws GeneralSecurityException {
        AtomicReference atomicReference = this.zzb;
        zzhmw zzhmwVar = new zzhmw((zzhmz) atomicReference.get());
        zzhmwVar.zzb(zzhkuVar);
        atomicReference.set(new zzhmz(zzhmwVar, null));
    }

    public final synchronized void zzd(zzhmc zzhmcVar) throws GeneralSecurityException {
        AtomicReference atomicReference = this.zzb;
        zzhmw zzhmwVar = new zzhmw((zzhmz) atomicReference.get());
        zzhmwVar.zzc(zzhmcVar);
        atomicReference.set(new zzhmz(zzhmwVar, null));
    }

    public final synchronized void zze(zzhlz zzhlzVar) throws GeneralSecurityException {
        AtomicReference atomicReference = this.zzb;
        zzhmw zzhmwVar = new zzhmw((zzhmz) atomicReference.get());
        zzhmwVar.zzd(zzhlzVar);
        atomicReference.set(new zzhmz(zzhmwVar, null));
    }

    public final boolean zzf(zzhmv zzhmvVar) {
        return ((zzhmz) this.zzb.get()).zza(zzhmvVar);
    }

    public final zzhco zzg(zzhmv zzhmvVar, @Nullable zzhdi zzhdiVar) throws GeneralSecurityException {
        return ((zzhmz) this.zzb.get()).zzb(zzhmvVar, zzhdiVar);
    }

    public final zzhmv zzh(zzhco zzhcoVar, Class cls, @Nullable zzhdi zzhdiVar) throws GeneralSecurityException {
        return ((zzhmz) this.zzb.get()).zzc(zzhcoVar, cls, zzhdiVar);
    }

    public final boolean zzi(zzhmv zzhmvVar) {
        return ((zzhmz) this.zzb.get()).zzd(zzhmvVar);
    }

    public final zzhde zzj(zzhmv zzhmvVar) throws GeneralSecurityException {
        return ((zzhmz) this.zzb.get()).zze(zzhmvVar);
    }

    public final zzhmv zzk(zzhde zzhdeVar, Class cls) throws GeneralSecurityException {
        return ((zzhmz) this.zzb.get()).zzf(zzhdeVar, cls);
    }
}
