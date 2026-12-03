package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzyc implements zzws {
    private final zzhh zza;
    private final zzxl zzb;
    private int zzc;
    private final zzabf zzd;

    public zzyc(zzhh zzhhVar, final zzafl zzaflVar) {
        zzxl zzxlVar = new zzxl() { // from class: com.google.android.gms.internal.ads.zzyb
            @Override // com.google.android.gms.internal.ads.zzxl
            public final /* synthetic */ zzxm zza(zzpy zzpyVar) {
                return new zzvv(zzaflVar);
            }
        };
        zzabf zzabfVar = new zzabf(-1);
        this.zza = zzhhVar;
        this.zzb = zzxlVar;
        this.zzd = zzabfVar;
        this.zzc = 1048576;
    }

    public final zzyc zza(int i) {
        this.zzc = i;
        return this;
    }

    public final zzyd zzb(zzak zzakVar) {
        zzag zzagVar = zzakVar.zzb;
        zzagVar.getClass();
        zzhh zzhhVar = this.zza;
        zzxl zzxlVar = this.zzb;
        zzagVar.getClass();
        return new zzyd(zzakVar, zzhhVar, zzxlVar, zztw.zza, this.zzd, this.zzc, false, 0, null, null, null);
    }
}
