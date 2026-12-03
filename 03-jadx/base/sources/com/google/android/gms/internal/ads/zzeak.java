package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.dynamic.ObjectWrapper;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeak implements zzdzz {
    private final long zza;
    private final zzesp zzb;

    zzeak(long j, Context context, zzead zzeadVar, zzcmo zzcmoVar, String str) {
        this.zza = j;
        zzfhp zzfhpVarZzn = zzcmoVar.zzn();
        zzfhpVarZzn.zzd(context);
        zzfhpVarZzn.zzb(new com.google.android.gms.ads.internal.client.zzr());
        zzfhpVarZzn.zzc(str);
        zzesp zzespVarZza = zzfhpVarZzn.zza().zza();
        this.zzb = zzespVarZza;
        zzespVarZza.zzdS(new zzeaj(this, zzeadVar));
    }

    @Override // com.google.android.gms.internal.ads.zzdzz
    public final void zza(com.google.android.gms.ads.internal.client.zzm zzmVar) {
        this.zzb.zze(zzmVar);
    }

    @Override // com.google.android.gms.internal.ads.zzdzz
    public final void zzb() {
        this.zzb.zzR(ObjectWrapper.wrap(null));
    }

    @Override // com.google.android.gms.internal.ads.zzdzz
    public final void zzc() {
        this.zzb.zzc();
    }

    final /* synthetic */ long zzd() {
        return this.zza;
    }
}
