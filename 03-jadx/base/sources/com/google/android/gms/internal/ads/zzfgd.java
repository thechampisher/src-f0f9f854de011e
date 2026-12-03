package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.Iterator;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfgd implements zzfhb {
    private zzdbe zza;
    private final Executor zzb = zzhbm.zza();

    public final zzdbe zza() {
        return this.zza;
    }

    public final ListenableFuture zzb(zzfhc zzfhcVar, zzfha zzfhaVar, zzdbe zzdbeVar) {
        zzdbd zzdbdVarZza = zzfhaVar.zza(zzfhcVar.zzb);
        zzdbdVarZza.zzj(new zzfhf(true));
        zzdbe zzdbeVar2 = (zzdbe) zzdbdVarZza.zzh();
        this.zza = zzdbeVar2;
        final zzcyc zzcycVarZza = zzdbeVar2.zza();
        final zzfmb zzfmbVar = new zzfmb();
        zzhan zzhanVarZzw = zzhan.zzw(zzcycVarZza.zzb());
        zzhad zzhadVar = new zzhad(this) { // from class: com.google.android.gms.internal.ads.zzfgc
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                zzfjv zzfjvVar = (zzfjv) obj;
                zzfmbVar.zzb = zzfjvVar;
                Iterator it = zzfjvVar.zzb.zza.iterator();
                boolean z = false;
                while (it.hasNext()) {
                    Iterator it2 = ((zzfjk) it.next()).zza.iterator();
                    while (it2.hasNext()) {
                        if (!((String) it2.next()).contains("FirstPartyRenderer")) {
                            return zzhav.zza(null);
                        }
                        z = true;
                    }
                }
                if (z) {
                    return zzcycVarZza.zzc(zzhav.zza(zzfjvVar));
                }
                return zzhav.zza(null);
            }
        };
        Executor executor = this.zzb;
        return (zzhan) zzhav.zzk((zzhan) zzhav.zzj(zzhanVarZzw, zzhadVar, executor), new zzgsa() { // from class: com.google.android.gms.internal.ads.zzfgb
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj) {
                zzfmb zzfmbVar2 = zzfmbVar;
                zzfmbVar2.zzc = (zzcwy) obj;
                return zzfmbVar2;
            }
        }, executor);
    }

    @Override // com.google.android.gms.internal.ads.zzfhb
    public final /* bridge */ /* synthetic */ ListenableFuture zzc(zzfhc zzfhcVar, zzfha zzfhaVar, Object obj) {
        return zzb(zzfhcVar, zzfhaVar, null);
    }

    @Override // com.google.android.gms.internal.ads.zzfhb
    public final /* synthetic */ Object zzd() {
        return this.zza;
    }
}
