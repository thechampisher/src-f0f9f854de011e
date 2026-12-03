package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzagp extends zzafu {
    final /* synthetic */ zzagj zza;
    final /* synthetic */ zzagq zzb;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    zzagp(zzagq zzagqVar, zzagj zzagjVar, zzagj zzagjVar2) {
        super(zzagjVar);
        this.zza = zzagjVar2;
        Objects.requireNonNull(zzagqVar);
        this.zzb = zzagqVar;
    }

    @Override // com.google.android.gms.internal.ads.zzafu, com.google.android.gms.internal.ads.zzagj
    public final zzagh zzc(long j) {
        zzagh zzaghVarZzc = this.zza.zzc(j);
        zzagk zzagkVar = zzaghVarZzc.zza;
        long j2 = zzagkVar.zzb;
        zzagq zzagqVar = this.zzb;
        zzagk zzagkVar2 = new zzagk(j2, zzagkVar.zzc + zzagqVar.zza());
        zzagk zzagkVar3 = zzaghVarZzc.zzb;
        return new zzagh(zzagkVar2, new zzagk(zzagkVar3.zzb, zzagkVar3.zzc + zzagqVar.zza()));
    }
}
