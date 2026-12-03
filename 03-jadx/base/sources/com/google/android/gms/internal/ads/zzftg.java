package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzftg extends zzcbt {
    private zzcbn zza;
    private zzfrs zzb;
    private String zzc;

    zzftg(zzcbn zzcbnVar, zzfrs zzfrsVar, String str) {
        this.zza = zzcbnVar;
        this.zzb = zzfrsVar;
        this.zzc = str;
    }

    @Override // com.google.android.gms.internal.ads.zzcbu
    public final void zze() {
        zzfrs zzfrsVar = this.zzb;
        zzcbn zzcbnVar = this.zza;
        if (zzcbnVar == null || zzfrsVar == null) {
            return;
        }
        zzfrsVar.zza(zzcbnVar);
        this.zza = null;
        this.zzb = null;
        this.zzc = null;
    }

    @Override // com.google.android.gms.internal.ads.zzcbu
    public final void zzf(int i) {
        this.zza = null;
        this.zzb = null;
        this.zzc = null;
    }

    @Override // com.google.android.gms.internal.ads.zzcbu
    public final void zzg(com.google.android.gms.ads.internal.client.zze zzeVar) {
        zzfrs zzfrsVar = this.zzb;
        if (this.zza == null || zzfrsVar == null) {
            return;
        }
        String string = zzeVar.zzb().toString();
        String str = this.zzc;
        StringBuilder sb = new StringBuilder(String.valueOf(string).length() + 51 + String.valueOf(str).length());
        sb.append("Failed to load rewarded ad with error: ");
        sb.append(string);
        sb.append(", adUnitId: ");
        sb.append(str);
        com.google.android.gms.ads.internal.util.client.zzo.zzi(sb.toString());
        ((zzfsr) zzfrsVar).zza.zzE(zzeVar);
        this.zza = null;
        this.zzb = null;
        this.zzc = null;
    }
}
