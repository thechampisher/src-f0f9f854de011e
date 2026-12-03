package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdad implements zzdfc, zzdkp {
    private final Context zza;
    private final zzfkd zzb;
    private final VersionInfoParcel zzc;
    private final com.google.android.gms.ads.internal.util.zzg zzd;
    private final zzebb zze;
    private final zzfpm zzf;
    private final zzebw zzg;

    public zzdad(Context context, zzfkd zzfkdVar, VersionInfoParcel versionInfoParcel, com.google.android.gms.ads.internal.util.zzg zzgVar, zzebb zzebbVar, zzfpm zzfpmVar, zzebw zzebwVar) {
        this.zza = context;
        this.zzb = zzfkdVar;
        this.zzc = versionInfoParcel;
        this.zzd = zzgVar;
        this.zze = zzebbVar;
        this.zzf = zzfpmVar;
        this.zzg = zzebwVar;
    }

    private final void zzc() {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzeT)).booleanValue()) {
            com.google.android.gms.ads.internal.util.zzg zzgVar = this.zzd;
            Context context = this.zza;
            VersionInfoParcel versionInfoParcel = this.zzc;
            zzfkd zzfkdVar = this.zzb;
            zzfpm zzfpmVar = this.zzf;
            zzebw zzebwVar = this.zzg;
            com.google.android.gms.ads.internal.zzt.zzl().zzb(context, versionInfoParcel, zzfkdVar.zzg, zzgVar.zzi(), zzfpmVar, zzebwVar.zzs());
        }
        this.zze.zzc();
    }

    @Override // com.google.android.gms.internal.ads.zzdkp
    public final void zzd(com.google.android.gms.ads.nonagon.signalgeneration.zzbc zzbcVar) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzeU)).booleanValue()) {
            zzc();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdfc
    public final void zzdP(zzcai zzcaiVar) {
        zzc();
    }

    @Override // com.google.android.gms.internal.ads.zzdfc
    public final void zzdQ(zzfjv zzfjvVar) {
    }

    @Override // com.google.android.gms.internal.ads.zzdkp
    public final void zze(String str) {
    }
}
