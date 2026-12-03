package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhp implements zzhh {
    private zzig zzb;
    private String zzc;
    private boolean zzf;
    private final zzia zza = new zzia();
    private int zzd = 8000;
    private int zze = 8000;

    public final zzhp zzb(String str) {
        this.zzc = str;
        return this;
    }

    public final zzhp zzc(int i) {
        this.zzd = i;
        return this;
    }

    public final zzhp zzd(int i) {
        this.zze = i;
        return this;
    }

    public final zzhp zze(boolean z) {
        this.zzf = true;
        return this;
    }

    public final zzhp zzf(zzig zzigVar) {
        this.zzb = zzigVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzhh
    /* JADX INFO: renamed from: zzg, reason: merged with bridge method [inline-methods] */
    public final zzht zza() {
        zzht zzhtVar = new zzht(this.zzc, this.zzd, this.zze, this.zzf, false, this.zza, null, false, null);
        zzig zzigVar = this.zzb;
        if (zzigVar != null) {
            zzhtVar.zze(zzigVar);
        }
        return zzhtVar;
    }
}
