package com.google.android.gms.internal.ads;

import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhec extends zzhdv {
    private final zzhek zza;
    private final zziaa zzb;
    private final zziaa zzc;
    private final zzhzy zzd;

    @Nullable
    private final Integer zze;

    /* synthetic */ zzhec(zzhek zzhekVar, zziaa zziaaVar, zziaa zziaaVar2, zzhzy zzhzyVar, Integer num, byte[] bArr) {
        this.zza = zzhekVar;
        this.zzb = zziaaVar;
        this.zzc = zziaaVar2;
        this.zzd = zzhzyVar;
        this.zze = num;
    }

    public static zzheb zzd() {
        return new zzheb(null);
    }

    @Override // com.google.android.gms.internal.ads.zzhdv, com.google.android.gms.internal.ads.zzhco
    public final /* synthetic */ zzhde zza() {
        return this.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzhco
    @Nullable
    public final Integer zzb() {
        return this.zze;
    }

    @Override // com.google.android.gms.internal.ads.zzhdv
    public final zzhzy zzc() {
        return this.zzd;
    }

    public final zziaa zze() {
        return this.zzb;
    }

    public final zziaa zzf() {
        return this.zzc;
    }

    public final zzhek zzg() {
        return this.zza;
    }
}
