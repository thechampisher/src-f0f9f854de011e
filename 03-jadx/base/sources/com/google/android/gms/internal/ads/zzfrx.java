package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfrx extends zzbfq {
    private zzfrs zza;
    private String zzb;

    zzfrx(zzfrs zzfrsVar, String str) {
        this.zza = zzfrsVar;
        this.zzb = str;
    }

    @Override // com.google.android.gms.internal.ads.zzbfr
    public final void zzb(zzbfo zzbfoVar) {
        zzfrs zzfrsVar = this.zza;
        if (zzfrsVar == null) {
            return;
        }
        zzfrsVar.zza(zzbfoVar);
        this.zza = null;
        this.zzb = null;
    }

    @Override // com.google.android.gms.internal.ads.zzbfr
    public final void zzc(int i) {
        this.zza = null;
        this.zzb = null;
    }

    @Override // com.google.android.gms.internal.ads.zzbfr
    public final void zzd(com.google.android.gms.ads.internal.client.zze zzeVar) {
        zzfrs zzfrsVar = this.zza;
        if (zzfrsVar == null) {
            return;
        }
        String string = zzeVar.zzb().toString();
        String str = this.zzb;
        StringBuilder sb = new StringBuilder(string.length() + 60 + String.valueOf(str).length());
        sb.append("Failed to load app open ad with error parcel: ");
        sb.append(string);
        sb.append(" for ad unit: ");
        sb.append(str);
        com.google.android.gms.ads.internal.util.client.zzo.zzi(sb.toString());
        ((zzfsr) zzfrsVar).zza.zzE(zzeVar);
        this.zza = null;
        this.zzb = null;
    }
}
