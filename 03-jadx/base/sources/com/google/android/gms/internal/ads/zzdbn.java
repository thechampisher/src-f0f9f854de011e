package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdbn implements zzilu {
    private final zzdbg zza;

    private zzdbn(zzdbg zzdbgVar) {
        this.zza = zzdbgVar;
    }

    public static zzdbn zzc(zzdbg zzdbgVar) {
        return new zzdbn(zzdbgVar);
    }

    public static zzfkd zzd(zzdbg zzdbgVar) {
        zzfkd zzfkdVarZzb = zzdbgVar.zzb();
        zzimc.zzb(zzfkdVarZzb);
        return zzfkdVarZzb;
    }

    public final zzfkd zza() {
        return zzd(this.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        return zzd(this.zza);
    }
}
