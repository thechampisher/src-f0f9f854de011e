package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzahc implements zzagj {
    final /* synthetic */ zzahe zza;
    private final long zzb;

    public zzahc(zzahe zzaheVar, long j) {
        Objects.requireNonNull(zzaheVar);
        this.zza = zzaheVar;
        this.zzb = j;
    }

    @Override // com.google.android.gms.internal.ads.zzagj
    public final long zza() {
        return this.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzagj
    public final boolean zzb() {
        return true;
    }

    @Override // com.google.android.gms.internal.ads.zzagj
    public final zzagh zzc(long j) {
        zzahe zzaheVar = this.zza;
        zzagh zzaghVarZzg = zzaheVar.zzh()[0].zzg(j);
        for (int i = 1; i < zzaheVar.zzh().length; i++) {
            zzagh zzaghVarZzg2 = zzaheVar.zzh()[i].zzg(j);
            if (zzaghVarZzg2.zza.zzc < zzaghVarZzg.zza.zzc) {
                zzaghVarZzg = zzaghVarZzg2;
            }
        }
        return zzaghVarZzg;
    }
}
