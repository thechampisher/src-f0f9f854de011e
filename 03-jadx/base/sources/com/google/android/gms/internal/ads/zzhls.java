package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhls {
    private static final zzhls zza = new zzhls();
    private final AtomicReference zzb = new AtomicReference(new zzhmn(new zzhmk(null), null));

    zzhls() {
    }

    public static zzhls zza() {
        return zza;
    }

    public final synchronized void zzb(zzhmj zzhmjVar) throws GeneralSecurityException {
        AtomicReference atomicReference = this.zzb;
        zzhmk zzhmkVar = new zzhmk((zzhmn) atomicReference.get(), null);
        zzhmkVar.zza(zzhmjVar);
        atomicReference.set(new zzhmn(zzhmkVar, null));
    }

    public final synchronized void zzc(zzhmp zzhmpVar) throws GeneralSecurityException {
        AtomicReference atomicReference = this.zzb;
        zzhmk zzhmkVar = new zzhmk((zzhmn) atomicReference.get(), null);
        zzhmkVar.zzb(zzhmpVar);
        atomicReference.set(new zzhmn(zzhmkVar, null));
    }

    public final Object zzd(zzhco zzhcoVar, Class cls) throws GeneralSecurityException {
        return ((zzhmn) this.zzb.get()).zzb(zzhcoVar, cls);
    }

    public final Object zze(zzhky zzhkyVar, zzhlg zzhlgVar, Class cls) throws GeneralSecurityException {
        return ((zzhmn) this.zzb.get()).zzc(zzhkyVar, zzhlgVar, cls);
    }
}
